#include "eh_agent.h"
#include "esp_err.h"

extern "C" void tab5_userdemo_main();

extern "C" void app_main()
{
    ESP_ERROR_CHECK(eh_agent_start());
    tab5_userdemo_main();
}
