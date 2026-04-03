#ifndef BNO055_STM32_H_
#define BNO055_STM32_H_

#ifdef __cplusplus
  extern "C" {
#endif

#include "bno055.h"
#include "stm32g4xx_hal.h"

/* Compatibility defines: HAL_I2C_STATE_TIMEOUT and HAL_I2C_STATE_ERROR were
   removed from STM32G4 HAL (present in STM32F4 HAL). Define as unused values
   so bno055_stm32.c compiles without modification. */
#ifndef HAL_I2C_STATE_TIMEOUT
#define HAL_I2C_STATE_TIMEOUT  0xA0U
#endif
#ifndef HAL_I2C_STATE_ERROR
#define HAL_I2C_STATE_ERROR    0xE0U
#endif

void bno055_assignI2C(I2C_HandleTypeDef *i2cHandle);
void bno055_delay(int time);
void bno055_writeData(uint8_t reg, uint8_t data);
void bno055_readData(uint8_t reg, uint8_t *data, uint8_t len);

#ifdef __cplusplus
  }
#endif
#endif  // BNO055_STM32_H_
