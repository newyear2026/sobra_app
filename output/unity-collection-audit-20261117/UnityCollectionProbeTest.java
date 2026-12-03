package com.sobra.app.sobra_app;

import android.content.Context;
import android.util.Log;
import androidx.test.core.app.ApplicationProvider;
import androidx.test.platform.app.InstrumentationRegistry;
import androidx.test.ext.junit.runners.AndroidJUnit4;
import com.unity3d.ads.UnityAds;
import com.unity3d.ads.IUnityAdsInitializationListener;
import com.unity3d.services.core.di.ServiceProvider;
import com.unity3d.ads.core.data.repository.SessionRepository;
import gatewayprotocol.v1.NativeConfigurationOuterClass;
import kotlin.jvm.internal.Reflection;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.json.JSONObject;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;
import static org.junit.Assert.*;

/** Temporary read-only SDK configuration probe. Never loads or shows an ad. */
@RunWith(AndroidJUnit4.class)
public class UnityCollectionProbeTest {
    @Test public void inspectFreshServerCollectionConfiguration() throws Exception {
        Context ctx = ApplicationProvider.getApplicationContext();
        CountDownLatch initialized = new CountDownLatch(1);
        AtomicReference<String> failure = new AtomicReference<>();
        InstrumentationRegistry.getInstrumentation().runOnMainSync(() -> {
            // Only this isolated QA process: inspect collection with explicit tester permission.
            UnityAds.setUserConsent(true);
            UnityAds.setUserOptOut(false);
            UnityAds.initialize(ctx, "800436544", false, new IUnityAdsInitializationListener() {
                public void onInitializationComplete() { initialized.countDown(); }
                public void onInitializationFailed(UnityAds.UnityAdsInitializationError error, String message) {
                    failure.set(error + ": " + message); initialized.countDown();
                }
            });
        });
        assertTrue("Unity init timed out", initialized.await(45, TimeUnit.SECONDS));
        assertNull(failure.get(), failure.get());
        assertTrue(UnityAds.isInitialized());
        SessionRepository repository = ServiceProvider.INSTANCE.getRegistry().getService(
            "", Reflection.getOrCreateKotlinClass(SessionRepository.class));
        NativeConfigurationOuterClass.NativeConfiguration config = repository.getNativeConfiguration();
        JSONObject result = new JSONObject();
        result.put("gameId", "800436544");
        result.put("sdkVersion", UnityAds.getVersion());
        result.put("testMode", repository.isTestModeEnabled());
        result.put("collectLifecycleEvents", config.getFeatureFlags().getCollectLifecycleEvents());
        result.put("enableIapEvent", config.getEnableIapEvent());
        result.put("collectIlrData", config.getFeatureFlags().getCollectIlrData());
        result.put("collectAccelerometer", config.getFeatureFlags().getCollectAccelerometer());
        result.put("observableAndroidActivitiesCount", config.getObservableAndroidActivitiesCount());
        result.put("adLoadOrShowCalled", false);
        Log.i("UNITY_COLLECTION_PROBE", result.toString());
        System.out.println("UNITY_COLLECTION_PROBE " + result);
        assertFalse(repository.isTestModeEnabled());
    }
}
