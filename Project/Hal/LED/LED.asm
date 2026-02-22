
_LED_Init:

;LED.C,4 :: 		void LED_Init(unsigned char Port, unsigned char Pin)
;LED.C,6 :: 		GPIO_SetPinDirection(Port, Pin, GPIO_OUTPUT);
	MOVF       FARG_LED_Init_Port+0, 0
	MOVWF      FARG_GPIO_SetPinDirection_Port+0
	MOVF       FARG_LED_Init_Pin+0, 0
	MOVWF      FARG_GPIO_SetPinDirection_Pin+0
	CLRF       FARG_GPIO_SetPinDirection_Direction+0
	CALL       _GPIO_SetPinDirection+0
;LED.C,7 :: 		}
L_end_LED_Init:
	RETURN
; end of _LED_Init

_LED_On:

;LED.C,9 :: 		void LED_On(unsigned char Port, unsigned char Pin)
;LED.C,11 :: 		GPIO_SetPinValue(Port, Pin, GPIO_HIGH);
	MOVF       FARG_LED_On_Port+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Port+0
	MOVF       FARG_LED_On_Pin+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Pin+0
	MOVLW      1
	MOVWF      FARG_GPIO_SetPinValue_Value+0
	CALL       _GPIO_SetPinValue+0
;LED.C,12 :: 		}
L_end_LED_On:
	RETURN
; end of _LED_On

_LED_Off:

;LED.C,14 :: 		void LED_Off(unsigned char Port, unsigned char Pin)
;LED.C,16 :: 		GPIO_SetPinValue(Port, Pin, GPIO_LOW);
	MOVF       FARG_LED_Off_Port+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Port+0
	MOVF       FARG_LED_Off_Pin+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Pin+0
	CLRF       FARG_GPIO_SetPinValue_Value+0
	CALL       _GPIO_SetPinValue+0
;LED.C,17 :: 		}
L_end_LED_Off:
	RETURN
; end of _LED_Off

_LED_Toggle:

;LED.C,19 :: 		void LED_Toggle(unsigned char Port, unsigned char Pin)
;LED.C,21 :: 		u8 current = GPIO_GetPinValue(Port, Pin);
	MOVF       FARG_LED_Toggle_Port+0, 0
	MOVWF      FARG_GPIO_GetPinValue_Port+0
	MOVF       FARG_LED_Toggle_Pin+0, 0
	MOVWF      FARG_GPIO_GetPinValue_Pin+0
	CALL       _GPIO_GetPinValue+0
;LED.C,23 :: 		if(current == GPIO_HIGH)
	MOVF       R0+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_LED_Toggle0
;LED.C,24 :: 		GPIO_SetPinValue(Port, Pin, GPIO_LOW);
	MOVF       FARG_LED_Toggle_Port+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Port+0
	MOVF       FARG_LED_Toggle_Pin+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Pin+0
	CLRF       FARG_GPIO_SetPinValue_Value+0
	CALL       _GPIO_SetPinValue+0
	GOTO       L_LED_Toggle1
L_LED_Toggle0:
;LED.C,26 :: 		GPIO_SetPinValue(Port, Pin, GPIO_HIGH);
	MOVF       FARG_LED_Toggle_Port+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Port+0
	MOVF       FARG_LED_Toggle_Pin+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Pin+0
	MOVLW      1
	MOVWF      FARG_GPIO_SetPinValue_Value+0
	CALL       _GPIO_SetPinValue+0
L_LED_Toggle1:
;LED.C,27 :: 		}
L_end_LED_Toggle:
	RETURN
; end of _LED_Toggle
