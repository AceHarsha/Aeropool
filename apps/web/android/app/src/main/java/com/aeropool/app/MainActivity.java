package com.aeropool.app;

import android.net.Uri;
import android.os.Bundle;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.view.ViewGroup;
import androidx.core.graphics.Insets;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.WindowCompat;
import com.getcapacitor.BridgeActivity;
import com.getcapacitor.BridgeWebViewClient;
import java.util.Map;
import java.io.InputStream;
import java.io.IOException;

public class MainActivity extends BridgeActivity {
    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        WindowCompat.getInsetsController(getWindow(), getWindow().getDecorView()).setAppearanceLightStatusBars(true);
        WindowCompat.getInsetsController(getWindow(), getWindow().getDecorView()).setAppearanceLightNavigationBars(true);
        // Include the IME in the WebView bounds on edge-to-edge Android versions.
        ViewCompat.setOnApplyWindowInsetsListener(bridge.getWebView(), (view, windowInsets) -> {
            Insets insets = windowInsets.getInsets(WindowInsetsCompat.Type.systemBars() |
                WindowInsetsCompat.Type.displayCutout() | WindowInsetsCompat.Type.ime());
            ViewGroup.MarginLayoutParams margins = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
            boolean changed = margins.leftMargin != insets.left || margins.topMargin != insets.top ||
                margins.rightMargin != insets.right || margins.bottomMargin != insets.bottom;
            if (changed) {
                margins.setMargins(insets.left, insets.top, insets.right, insets.bottom);
                view.setLayoutParams(margins);
                if (windowInsets.isVisible(WindowInsetsCompat.Type.ime())) {
                    view.post(() -> bridge.getWebView().evaluateJavascript(
                        "if (document.activeElement && /INPUT|TEXTAREA|SELECT/.test(document.activeElement.tagName)) document.activeElement.scrollIntoView({block:'center'});", null));
                }
            }
            return WindowInsetsCompat.CONSUMED;
        });
        ViewCompat.requestApplyInsets(bridge.getWebView());
        // Next's export has one HTML document per route. Capacitor's default SPA
        // fallback always serves the home document, breaking reloads of nested routes.
        bridge.setWebViewClient(new BridgeWebViewClient(bridge) {
            @Override
            public WebResourceResponse shouldInterceptRequest(WebView view, WebResourceRequest request) {
                Uri original = request.getUrl();
                String path = original.getPath();
                if (request.isForMainFrame() && "localhost".equals(original.getHost()) &&
                    "http".equals(original.getScheme()) && path != null && !path.equals("/") && !path.contains(".")) {
                    String asset = path.replaceAll("/+$", "") + "/index.html";
                    try (InputStream ignored = getAssets().open("public" + asset)) {
                        Uri routed = original.buildUpon().path(asset).build();
                        return super.shouldInterceptRequest(view, new WebResourceRequest() {
                            public Uri getUrl() { return routed; }
                            public boolean isForMainFrame() { return request.isForMainFrame(); }
                            public boolean isRedirect() { return false; }
                            public boolean hasGesture() { return request.hasGesture(); }
                            public String getMethod() { return request.getMethod(); }
                            public Map<String, String> getRequestHeaders() { return request.getRequestHeaders(); }
                        });
                    } catch (IOException missingRoute) {
                        // Unknown routes retain Capacitor's normal fallback.
                    }
                }
                return super.shouldInterceptRequest(view, request);
            }
        });
    }
}
