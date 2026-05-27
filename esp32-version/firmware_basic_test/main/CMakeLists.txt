idf_component_register(SRCS "ethernet_example_main.c"
                       PRIV_REQUIRES esp_netif esp_eth esp_driver_gpio
                       INCLUDE_DIRS ".")
