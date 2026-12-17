#include "eh_agent.h"
#include "esp_err.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"

extern "C" void tab5_devos_main();

// devOS keeps the main task stack at 4 KB: it is allocated before the scheduler starts, from the
// small startup region ESP-Hosted also uses, and a bigger one boot-looped. Start the agent and devOS
// from a task created after the scheduler starts instead, as devOS does for its own bring-up.
static void esphub_start_task(void*)
{
    ESP_ERROR_CHECK(eh_agent_start());
    tab5_devos_main();
    vTaskDelete(nullptr);
}

extern "C" void app_main()
{
    xTaskCreatePinnedToCore(esphub_start_task, "esphub_start", 8192, nullptr, 1, nullptr, 0);
}
