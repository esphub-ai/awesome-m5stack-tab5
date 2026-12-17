#include "eh_agent.h"
#include "esp_err.h"

void gps_navigator_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    gps_navigator_main();
}
