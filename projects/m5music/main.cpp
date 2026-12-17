#include <cstring>

#include "eh_agent.h"
#include "esp_err.h"
#include "service_nvs.h"

extern "C" void m5music_main(void);

// M5MusicTab5 manages Wi-Fi itself and keeps one network in its own NVS store, set from its setup
// hotspot or Settings. Before it first connects, give an empty store the most recently used
// network saved in EspHub.
static void import_esphub_network()
{
    char ssid[SERVICE_NVS_SSID_MAX_LEN] = {};
    if (service_nvs_init() != ESP_OK || service_nvs_get_wifi_ssid(ssid, sizeof(ssid)) != ESP_OK ||
        ssid[0] != '\0') {
        return;
    }
    eh_wifi_config_t networks[EH_WIFI_MAX];
    const int count = eh_wifi_list(networks, EH_WIFI_MAX);
    for (int i = 0; i < count && i < EH_WIFI_MAX; i++) {
        if (std::strlen(networks[i].ssid) < SERVICE_NVS_SSID_MAX_LEN &&
            std::strlen(networks[i].password) < SERVICE_NVS_PASS_MAX_LEN) {
            service_nvs_set_wifi_ssid(networks[i].ssid);
            service_nvs_set_wifi_password(networks[i].password);
            service_nvs_commit();
            break;
        }
    }
    std::memset(networks, 0, sizeof(networks));
}

extern "C" void app_main()
{
    ESP_ERROR_CHECK(eh_agent_start());
    import_esphub_network();
    m5music_main();
}
