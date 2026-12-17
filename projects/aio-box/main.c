#include "eh_agent.h"
#include "esp_err.h"

void aio_box_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    aio_box_main();
}
