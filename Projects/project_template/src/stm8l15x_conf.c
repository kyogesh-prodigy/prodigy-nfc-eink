#include "stm8l15x_conf.h"

void system_configure(void) {
	CLK_SYSCLKDivConfig( CLK_SYSCLKDiv_1 );
}
