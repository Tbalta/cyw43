// This file contains stub implementations of functions that should be provided by the port.

#include <stddef.h>
#include <stdint.h>

// This should comes from lwip
uint16_t pbuf_copy_partial(void *p, void *dataptr, uint16_t len, uint16_t offset) {
    (void)p;
    (void)dataptr;
    (void)len;
    (void)offset;
    return 0;
}

void cyw43_cb_tcpip_init(void *self, int itf) {
    (void)self;
    (void)itf;
}

void cyw43_cb_tcpip_deinit(void *self, int itf) {
    (void)self;
    (void)itf;
}

void cyw43_cb_tcpip_set_link_up(void *self, int itf) {
    (void)self;
    (void)itf;
}

void cyw43_cb_tcpip_set_link_down(void *self, int itf) {
    (void)self;
    (void)itf;
}

void cyw43_cb_process_ethernet(void *cb_data, int itf, size_t len, const uint8_t *buf) {
    (void)cb_data;
    (void)itf;
    (void)len;
    (void)buf;
}

__attribute__((weak)) int cyw43_spi_init(void *self){
    return -1;
}
void cyw43_spi_deinit(void *self){
    
}
__attribute__((weak)) void cyw43_spi_gpio_setup(void){
    while (1){};    
}

__attribute__((weak)) void cyw43_spi_reset(void){
    while (1){};    
}
void cyw43_spi_set_polarity(void *self, int pol){
    
}
__attribute__((weak)) int cyw43_spi_transfer(void *self, const uint8_t *tx, size_t tx_length, uint8_t *rx, size_t rx_length){
    while (1){};
}

char *ioctl_cmd_name(int val)
{
    return "ioctl_cmd_name";
}

// TODO: implement in ADA
void panic (const char*)
{
    while (1)
    {
    }
    
}

__attribute__((weak)) void cyw43_bluetooth_hci_process(void)
{

}