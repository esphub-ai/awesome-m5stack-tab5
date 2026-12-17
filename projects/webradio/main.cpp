#include "eh_agent.h"
#include "esp_err.h"

extern "C" void webradio_main();

extern "C" void app_main()
{
    ESP_ERROR_CHECK(eh_agent_start());
    webradio_main();
}
