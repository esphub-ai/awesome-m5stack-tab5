#include <stdbool.h>
#include <string.h>

#include "eh_agent.h"
#include "esp_hosted_api.h"
#include "esp_err.h"
#include "esp_log.h"
#include "settings.h"

void tinkertab_main(void);

static const char *TAG = "esphub";

// TinkerTab keeps one Wi-Fi network in its own NVS settings and owns the Wi-Fi driver, so EspHub
// runs in App-managed mode: before TinkerTab first connects, give it a network saved in EspHub.
// A network TinkerTab already uses keeps its place and takes EspHub's password for that SSID;
// otherwise TinkerTab gets EspHub's most recently used network. The agent learns any network
// TinkerTab joins later, including one picked on its Wi-Fi screen.
static void share_esphub_wifi(void)
{
    eh_wifi_config_t nets[EH_WIFI_MAX];
    int n = eh_wifi_list(nets, EH_WIFI_MAX);
    if (n > EH_WIFI_MAX) {
        n = EH_WIFI_MAX;
    }
    if (n <= 0 || tab5_settings_init() != ESP_OK) {
        return;
    }

    char ssid[33] = {0};
    char pass[65] = {0};
    tab5_settings_get_wifi_ssid(ssid, sizeof(ssid));
    tab5_settings_get_wifi_pass(pass, sizeof(pass));
    const eh_wifi_config_t *pick = &nets[0];
    for (int i = 0; i < n; i++) {
        if (ssid[0] && strcmp(ssid, nets[i].ssid) == 0) {
            pick = &nets[i];
            break;
        }
    }
    if (strcmp(ssid, pick->ssid) != 0 || strcmp(pass, pick->password) != 0) {
        tab5_settings_set_wifi_ssid(pick->ssid);
        tab5_settings_set_wifi_pass(pick->password);
        ESP_LOGI(TAG, "TinkerTab Wi-Fi set to EspHub network '%s'", pick->ssid);
    }
    memset(pass, 0, sizeof(pass));
    memset(nets, 0, sizeof(nets));
}

void app_main(void)
{
    // ESP-Hosted starts here instead of in its global constructor (see the EspHub patch): before
    // the main task exists there is too little internal RAM for its tasks and buffers.
    ESP_ERROR_CHECK(esp_hosted_init());
    ESP_ERROR_CHECK(eh_agent_start());
    share_esphub_wifi();
    tinkertab_main();
}
