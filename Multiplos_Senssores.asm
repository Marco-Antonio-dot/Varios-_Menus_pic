
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;Multiplos_Senssores.c,38 :: 		void interrupt()
;Multiplos_Senssores.c,40 :: 		if(tmr0if_bit)
	BTFSS      TMR0IF_bit+0, BitPos(TMR0IF_bit+0)
	GOTO       L_interrupt0
;Multiplos_Senssores.c,42 :: 		tmr0if_bit=0x00;
	BCF        TMR0IF_bit+0, BitPos(TMR0IF_bit+0)
;Multiplos_Senssores.c,43 :: 		Calc_distancia();
	CALL       _Calc_distancia+0
;Multiplos_Senssores.c,44 :: 		Butt();
	CALL       _Butt+0
;Multiplos_Senssores.c,46 :: 		trigg=0x01;
	BSF        RB1_bit+0, BitPos(RB1_bit+0)
;Multiplos_Senssores.c,47 :: 		delay_us(10);
	MOVLW      3
	MOVWF      R13+0
L_interrupt1:
	DECFSZ     R13+0, 1
	GOTO       L_interrupt1
;Multiplos_Senssores.c,48 :: 		trigg=0x00;
	BCF        RB1_bit+0, BitPos(RB1_bit+0)
;Multiplos_Senssores.c,51 :: 		if(distancia > 75)        //teste rc5
	MOVF       _distancia+3, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__interrupt27
	MOVF       _distancia+2, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__interrupt27
	MOVF       _distancia+1, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__interrupt27
	MOVF       _distancia+0, 0
	SUBLW      75
L__interrupt27:
	BTFSC      STATUS+0, 0
	GOTO       L_interrupt2
;Multiplos_Senssores.c,52 :: 		portc|=(1<<5);
	BSF        PORTC+0, 5
L_interrupt2:
;Multiplos_Senssores.c,56 :: 		if(pwm > 35)               //teste rc5
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _pwm+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__interrupt28
	MOVF       _pwm+0, 0
	SUBLW      35
L__interrupt28:
	BTFSC      STATUS+0, 0
	GOTO       L_interrupt3
;Multiplos_Senssores.c,57 :: 		portc&=~(1<<5);
	BCF        PORTC+0, 5
L_interrupt3:
;Multiplos_Senssores.c,59 :: 		}//end flag   timer 0
L_interrupt0:
;Multiplos_Senssores.c,61 :: 		if(intf_bit)
	BTFSS      INTF_bit+0, BitPos(INTF_bit+0)
	GOTO       L_interrupt4
;Multiplos_Senssores.c,63 :: 		intf_bit=0x00;
	BCF        INTF_bit+0, BitPos(INTF_bit+0)
;Multiplos_Senssores.c,65 :: 		if(!tmr1on_bit)
	BTFSC      TMR1ON_bit+0, BitPos(TMR1ON_bit+0)
	GOTO       L_interrupt5
;Multiplos_Senssores.c,67 :: 		tmr1on_bit=0x01;
	BSF        TMR1ON_bit+0, BitPos(TMR1ON_bit+0)
;Multiplos_Senssores.c,68 :: 		intedg_bit=0x00;
	BCF        INTEDG_bit+0, BitPos(INTEDG_bit+0)
;Multiplos_Senssores.c,70 :: 		} //end timer 1
	GOTO       L_interrupt6
L_interrupt5:
;Multiplos_Senssores.c,74 :: 		tmr1on_bit=0x00;
	BCF        TMR1ON_bit+0, BitPos(TMR1ON_bit+0)
;Multiplos_Senssores.c,75 :: 		intedg_bit=0x01;
	BSF        INTEDG_bit+0, BitPos(INTEDG_bit+0)
;Multiplos_Senssores.c,76 :: 		echo=(tmr1h<<8) | tmr1l;
	CLRF       _echo+3
	MOVF       TMR1H+1, 0
	MOVWF      _echo+2
	MOVF       TMR1H+0, 0
	MOVWF      _echo+1
	CLRF       _echo+0
	MOVF       TMR1L+0, 0
	IORWF      _echo+0, 1
	MOVLW      0
	IORWF      _echo+1, 1
	MOVLW      0
	MOVWF      _echo+2
	MOVWF      _echo+3
;Multiplos_Senssores.c,77 :: 		tmr1h=0x00;
	CLRF       TMR1H+0
;Multiplos_Senssores.c,78 :: 		tmr1l=0x00;
	CLRF       TMR1L+0
;Multiplos_Senssores.c,80 :: 		}//end else
L_interrupt6:
;Multiplos_Senssores.c,82 :: 		}//end flag intf
L_interrupt4:
;Multiplos_Senssores.c,84 :: 		if(ccp1if_bit)
	BTFSS      CCP1IF_bit+0, BitPos(CCP1IF_bit+0)
	GOTO       L_interrupt7
;Multiplos_Senssores.c,86 :: 		ccp1if_bit=0x00;
	BCF        CCP1IF_bit+0, BitPos(CCP1IF_bit+0)
;Multiplos_Senssores.c,88 :: 		if(!flags.rc3)
	BTFSC      _flags+0, 3
	GOTO       L_interrupt8
;Multiplos_Senssores.c,90 :: 		time1=(ccpr1h<<8) | ccpr1l;
	CLRF       _time1+3
	MOVF       CCPR1H+1, 0
	MOVWF      _time1+2
	MOVF       CCPR1H+0, 0
	MOVWF      _time1+1
	CLRF       _time1+0
	MOVF       CCPR1L+0, 0
	IORWF      _time1+0, 1
	MOVLW      0
	IORWF      _time1+1, 1
	MOVLW      0
	MOVWF      _time1+2
	MOVWF      _time1+3
;Multiplos_Senssores.c,91 :: 		flags.rc3=0x01;
	BSF        _flags+0, 3
;Multiplos_Senssores.c,93 :: 		} //end flags.b0
	GOTO       L_interrupt9
L_interrupt8:
;Multiplos_Senssores.c,97 :: 		time2=(ccpr1h<<8) | ccpr1l;
	CLRF       _time2+3
	MOVF       CCPR1H+1, 0
	MOVWF      _time2+2
	MOVF       CCPR1H+0, 0
	MOVWF      _time2+1
	CLRF       _time2+0
	MOVF       CCPR1L+0, 0
	IORWF      _time2+0, 1
	MOVLW      0
	IORWF      _time2+1, 1
	MOVLW      0
	MOVWF      _time2+2
	MOVWF      _time2+3
;Multiplos_Senssores.c,98 :: 		flags.rc3=0x00;
	BCF        _flags+0, 3
;Multiplos_Senssores.c,99 :: 		flags.rc4=0x01;
	BSF        _flags+0, 4
;Multiplos_Senssores.c,102 :: 		}//end else
L_interrupt9:
;Multiplos_Senssores.c,104 :: 		}//end flag ccp
L_interrupt7:
;Multiplos_Senssores.c,106 :: 		}//end interrupção
L_end_interrupt:
L__interrupt26:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;Multiplos_Senssores.c,108 :: 		void main()
;Multiplos_Senssores.c,110 :: 		Setup();
	CALL       _Setup+0
;Multiplos_Senssores.c,112 :: 		while(1)
L_main10:
;Multiplos_Senssores.c,115 :: 		Calc_pwm();
	CALL       _Calc_pwm+0
;Multiplos_Senssores.c,116 :: 		Hertz();
	CALL       _Hertz+0
;Multiplos_Senssores.c,117 :: 		switch(control)
	GOTO       L_main12
;Multiplos_Senssores.c,119 :: 		case 1: Menu1();
L_main14:
	CALL       _Menu1+0
;Multiplos_Senssores.c,120 :: 		break;
	GOTO       L_main13
;Multiplos_Senssores.c,121 :: 		case 2: menu2();
L_main15:
	CALL       _Menu2+0
;Multiplos_Senssores.c,122 :: 		break;
	GOTO       L_main13
;Multiplos_Senssores.c,124 :: 		}//end switch
L_main12:
	MOVF       _control+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_main14
	MOVF       _control+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_main15
L_main13:
;Multiplos_Senssores.c,125 :: 		flags.rc4=0x00;
	BCF        _flags+0, 4
;Multiplos_Senssores.c,126 :: 		delay_ms(100);
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main16:
	DECFSZ     R13+0, 1
	GOTO       L_main16
	DECFSZ     R12+0, 1
	GOTO       L_main16
	NOP
	NOP
;Multiplos_Senssores.c,128 :: 		}//end while
	GOTO       L_main10
;Multiplos_Senssores.c,130 :: 		}//end main
L_end_main:
	GOTO       $+0
; end of _main

_Setup:

;Multiplos_Senssores.c,134 :: 		void Setup()
;Multiplos_Senssores.c,136 :: 		cmcon=0x07;
	MOVLW      7
	MOVWF      CMCON+0
;Multiplos_Senssores.c,137 :: 		option_reg=0x87;
	MOVLW      135
	MOVWF      OPTION_REG+0
;Multiplos_Senssores.c,138 :: 		intcon=0xf0;
	MOVLW      240
	MOVWF      INTCON+0
;Multiplos_Senssores.c,140 :: 		t1con=0x01;
	MOVLW      1
	MOVWF      T1CON+0
;Multiplos_Senssores.c,141 :: 		tmr1h=0x00;
	CLRF       TMR1H+0
;Multiplos_Senssores.c,142 :: 		tmr1l=0x00;
	CLRF       TMR1L+0
;Multiplos_Senssores.c,144 :: 		ccp1ie_bit=0x01;
	BSF        CCP1IE_bit+0, BitPos(CCP1IE_bit+0)
;Multiplos_Senssores.c,146 :: 		t2con=0x05;
	MOVLW      5
	MOVWF      T2CON+0
;Multiplos_Senssores.c,147 :: 		ccp2con=0x0e;
	MOVLW      14
	MOVWF      CCP2CON+0
;Multiplos_Senssores.c,148 :: 		pr2=0xff;
	MOVLW      255
	MOVWF      PR2+0
;Multiplos_Senssores.c,149 :: 		ccpr2l=0x00;
	CLRF       CCPR2L+0
;Multiplos_Senssores.c,150 :: 		ccp1con=0x07;
	MOVLW      7
	MOVWF      CCP1CON+0
;Multiplos_Senssores.c,152 :: 		txen_bit=0x01;
	BSF        TXEN_bit+0, BitPos(TXEN_bit+0)
;Multiplos_Senssores.c,153 :: 		brgh_bit=0x01;
	BSF        BRGH_bit+0, BitPos(BRGH_bit+0)
;Multiplos_Senssores.c,154 :: 		sync_bit=0x00;
	BCF        SYNC_bit+0, BitPos(SYNC_bit+0)
;Multiplos_Senssores.c,156 :: 		spen_bit=0x01;
	BSF        SPEN_bit+0, BitPos(SPEN_bit+0)
;Multiplos_Senssores.c,157 :: 		cren_bit=0x01;
	BSF        CREN_bit+0, BitPos(CREN_bit+0)
;Multiplos_Senssores.c,158 :: 		spbrg=0x19;
	MOVLW      25
	MOVWF      SPBRG+0
;Multiplos_Senssores.c,160 :: 		trisa=0x07;
	MOVLW      7
	MOVWF      TRISA+0
;Multiplos_Senssores.c,161 :: 		porta=0x00;
	CLRF       PORTA+0
;Multiplos_Senssores.c,163 :: 		trisb=0x01;
	MOVLW      1
	MOVWF      TRISB+0
;Multiplos_Senssores.c,164 :: 		portb=0x00;
	CLRF       PORTB+0
;Multiplos_Senssores.c,166 :: 		trisc=0x85;
	MOVLW      133
	MOVWF      TRISC+0
;Multiplos_Senssores.c,167 :: 		portc=0x00;
	CLRF       PORTC+0
;Multiplos_Senssores.c,169 :: 		lcd_init();
	CALL       _Lcd_Init+0
;Multiplos_Senssores.c,170 :: 		lcd_cmd(_LCD_CURSOR_OFF);
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Multiplos_Senssores.c,171 :: 		delay_ms(10);
	MOVLW      13
	MOVWF      R12+0
	MOVLW      251
	MOVWF      R13+0
L_Setup17:
	DECFSZ     R13+0, 1
	GOTO       L_Setup17
	DECFSZ     R12+0, 1
	GOTO       L_Setup17
	NOP
	NOP
;Multiplos_Senssores.c,173 :: 		}//end setup
L_end_Setup:
	RETURN
; end of _Setup

_Calc_distancia:

;Multiplos_Senssores.c,175 :: 		void Calc_distancia()
;Multiplos_Senssores.c,177 :: 		distancia=echo/58;
	MOVLW      58
	MOVWF      R4+0
	CLRF       R4+1
	CLRF       R4+2
	CLRF       R4+3
	MOVF       _echo+0, 0
	MOVWF      R0+0
	MOVF       _echo+1, 0
	MOVWF      R0+1
	MOVF       _echo+2, 0
	MOVWF      R0+2
	MOVF       _echo+3, 0
	MOVWF      R0+3
	CALL       _Div_32x32_U+0
	MOVF       R0+0, 0
	MOVWF      _distancia+0
	MOVF       R0+1, 0
	MOVWF      _distancia+1
	MOVF       R0+2, 0
	MOVWF      _distancia+2
	MOVF       R0+3, 0
	MOVWF      _distancia+3
;Multiplos_Senssores.c,179 :: 		}//end distancia
L_end_Calc_distancia:
	RETURN
; end of _Calc_distancia

_Calc_pwm:

;Multiplos_Senssores.c,181 :: 		void Calc_pwm()
;Multiplos_Senssores.c,183 :: 		ccpr2l=adc_read(0)>>2;
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      R2+0
	MOVF       R0+1, 0
	MOVWF      R2+1
	RRF        R2+1, 1
	RRF        R2+0, 1
	BCF        R2+1, 7
	RRF        R2+1, 1
	RRF        R2+0, 1
	BCF        R2+1, 7
	MOVF       R2+0, 0
	MOVWF      CCPR2L+0
;Multiplos_Senssores.c,184 :: 		pwm=ccpr2l;
	MOVF       CCPR2L+0, 0
	MOVWF      _pwm+0
	CLRF       _pwm+1
;Multiplos_Senssores.c,185 :: 		pwm/=2.55;
	MOVF       _pwm+0, 0
	MOVWF      R0+0
	MOVF       _pwm+1, 0
	MOVWF      R0+1
	CALL       _int2double+0
	MOVLW      51
	MOVWF      R4+0
	MOVLW      51
	MOVWF      R4+1
	MOVLW      35
	MOVWF      R4+2
	MOVLW      128
	MOVWF      R4+3
	CALL       _Div_32x32_FP+0
	CALL       _double2int+0
	MOVF       R0+0, 0
	MOVWF      _pwm+0
	MOVF       R0+1, 0
	MOVWF      _pwm+1
;Multiplos_Senssores.c,187 :: 		}//end pwm
L_end_Calc_pwm:
	RETURN
; end of _Calc_pwm

_Menu1:

;Multiplos_Senssores.c,189 :: 		void Menu1()
;Multiplos_Senssores.c,191 :: 		Clear();
	CALL       _Clear+0
;Multiplos_Senssores.c,193 :: 		wordtostr(distancia, txt);
	MOVF       _distancia+0, 0
	MOVWF      FARG_WordToStr_input+0
	MOVF       _distancia+1, 0
	MOVWF      FARG_WordToStr_input+1
	MOVLW      _txt+0
	MOVWF      FARG_WordToStr_output+0
	CALL       _WordToStr+0
;Multiplos_Senssores.c,194 :: 		lcd_out(1,1, str);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVF       _str+0, 0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Multiplos_Senssores.c,195 :: 		lcd_out(1, 9, txt);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      9
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Multiplos_Senssores.c,196 :: 		lcd_out_cp(" Cm");
	MOVLW      ?lstr3_Multiplos_Senssores+0
	MOVWF      FARG_Lcd_Out_CP_text+0
	CALL       _Lcd_Out_CP+0
;Multiplos_Senssores.c,198 :: 		inttostr(pwm, txt1);
	MOVF       _pwm+0, 0
	MOVWF      FARG_IntToStr_input+0
	MOVF       _pwm+1, 0
	MOVWF      FARG_IntToStr_input+1
	MOVLW      _txt1+0
	MOVWF      FARG_IntToStr_output+0
	CALL       _IntToStr+0
;Multiplos_Senssores.c,199 :: 		lcd_out(2,1, str1);
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVF       _str1+0, 0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Multiplos_Senssores.c,200 :: 		lcd_out(2, 9, txt1);
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      9
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt1+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Multiplos_Senssores.c,201 :: 		lcd_chr(2, 16, '%');
	MOVLW      2
	MOVWF      FARG_Lcd_Chr_row+0
	MOVLW      16
	MOVWF      FARG_Lcd_Chr_column+0
	MOVLW      37
	MOVWF      FARG_Lcd_Chr_out_char+0
	CALL       _Lcd_Chr+0
;Multiplos_Senssores.c,203 :: 		UART1_Write_Text(txt1);
	MOVLW      _txt1+0
	MOVWF      FARG_UART1_Write_Text_uart_text+0
	CALL       _UART1_Write_Text+0
;Multiplos_Senssores.c,204 :: 		UART1_Write_Text("%");
	MOVLW      ?lstr4_Multiplos_Senssores+0
	MOVWF      FARG_UART1_Write_Text_uart_text+0
	CALL       _UART1_Write_Text+0
;Multiplos_Senssores.c,206 :: 		UART1_Write_Text(txt);
	MOVLW      _txt+0
	MOVWF      FARG_UART1_Write_Text_uart_text+0
	CALL       _UART1_Write_Text+0
;Multiplos_Senssores.c,207 :: 		UART1_Write_Text("Cm");
	MOVLW      ?lstr5_Multiplos_Senssores+0
	MOVWF      FARG_UART1_Write_Text_uart_text+0
	CALL       _UART1_Write_Text+0
;Multiplos_Senssores.c,211 :: 		txreg=10;
	MOVLW      10
	MOVWF      TXREG+0
;Multiplos_Senssores.c,212 :: 		txreg=13;
	MOVLW      13
	MOVWF      TXREG+0
;Multiplos_Senssores.c,214 :: 		}//end menu1
L_end_Menu1:
	RETURN
; end of _Menu1

_Menu2:

;Multiplos_Senssores.c,216 :: 		void Menu2()
;Multiplos_Senssores.c,218 :: 		Clear();
	CALL       _Clear+0
;Multiplos_Senssores.c,219 :: 		lcd_out(1, 1,"Frequencia");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr6_Multiplos_Senssores+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Multiplos_Senssores.c,220 :: 		longtostr(freq, txt2);
	MOVF       _freq+0, 0
	MOVWF      FARG_LongToStr_input+0
	MOVF       _freq+1, 0
	MOVWF      FARG_LongToStr_input+1
	MOVF       _freq+2, 0
	MOVWF      FARG_LongToStr_input+2
	MOVF       _freq+3, 0
	MOVWF      FARG_LongToStr_input+3
	MOVLW      _txt2+0
	MOVWF      FARG_LongToStr_output+0
	CALL       _LongToStr+0
;Multiplos_Senssores.c,221 :: 		lcd_out(2, 2, txt2);
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      2
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt2+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Multiplos_Senssores.c,222 :: 		lcd_out(2,13, " Hz");
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      13
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr7_Multiplos_Senssores+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Multiplos_Senssores.c,224 :: 		}//end menu2
L_end_Menu2:
	RETURN
; end of _Menu2

_Butt:

;Multiplos_Senssores.c,226 :: 		void Butt()
;Multiplos_Senssores.c,228 :: 		if(rc0_bit)    flags.rc0=0x01;
	BTFSS      RC0_bit+0, BitPos(RC0_bit+0)
	GOTO       L_Butt18
	BSF        _flags+0, 0
L_Butt18:
;Multiplos_Senssores.c,229 :: 		if(!rc0_bit && flags.rc0)
	BTFSC      RC0_bit+0, BitPos(RC0_bit+0)
	GOTO       L_Butt21
	BTFSS      _flags+0, 0
	GOTO       L_Butt21
L__Butt24:
;Multiplos_Senssores.c,231 :: 		flags.rc0=0x00;
	BCF        _flags+0, 0
;Multiplos_Senssores.c,232 :: 		control++;
	INCF       _control+0, 1
;Multiplos_Senssores.c,233 :: 		if(control>2) control=0x01;
	MOVF       _control+0, 0
	SUBLW      2
	BTFSC      STATUS+0, 0
	GOTO       L_Butt22
	MOVLW      1
	MOVWF      _control+0
L_Butt22:
;Multiplos_Senssores.c,235 :: 		clr=0x01;
	BSF        _clr+0, BitPos(_clr+0)
;Multiplos_Senssores.c,237 :: 		}//end
L_Butt21:
;Multiplos_Senssores.c,239 :: 		}//end butt
L_end_Butt:
	RETURN
; end of _Butt

_Clear:

;Multiplos_Senssores.c,241 :: 		void Clear()
;Multiplos_Senssores.c,243 :: 		if(clr)
	BTFSS      _clr+0, BitPos(_clr+0)
	GOTO       L_Clear23
;Multiplos_Senssores.c,245 :: 		clr=0x00;
	BCF        _clr+0, BitPos(_clr+0)
;Multiplos_Senssores.c,246 :: 		lcd_cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Multiplos_Senssores.c,248 :: 		}//end clr
L_Clear23:
;Multiplos_Senssores.c,250 :: 		}//end clear
L_end_Clear:
	RETURN
; end of _Clear

_Hertz:

;Multiplos_Senssores.c,252 :: 		void Hertz()
;Multiplos_Senssores.c,254 :: 		time2=abs(time2 - time1);
	MOVF       _time1+0, 0
	SUBWF      _time2+0, 0
	MOVWF      FARG_abs_a+0
	MOVF       _time1+1, 0
	BTFSS      STATUS+0, 0
	ADDLW      1
	SUBWF      _time2+1, 0
	MOVWF      FARG_abs_a+1
	CALL       _abs+0
	MOVF       R0+0, 0
	MOVWF      _time2+0
	MOVF       R0+1, 0
	MOVWF      _time2+1
	MOVLW      0
	BTFSC      _time2+1, 7
	MOVLW      255
	MOVWF      _time2+2
	MOVWF      _time2+3
;Multiplos_Senssores.c,255 :: 		time2=(time2)>>4;
	MOVLW      4
	MOVWF      R4+0
	MOVF       _time2+0, 0
	MOVWF      R0+0
	MOVF       _time2+1, 0
	MOVWF      R0+1
	MOVF       _time2+2, 0
	MOVWF      R0+2
	MOVF       _time2+3, 0
	MOVWF      R0+3
	MOVF       R4+0, 0
L__Hertz38:
	BTFSC      STATUS+0, 2
	GOTO       L__Hertz39
	RRF        R0+3, 1
	RRF        R0+2, 1
	RRF        R0+1, 1
	RRF        R0+0, 1
	BCF        R0+3, 7
	ADDLW      255
	GOTO       L__Hertz38
L__Hertz39:
	MOVF       R0+0, 0
	MOVWF      _time2+0
	MOVF       R0+1, 0
	MOVWF      _time2+1
	MOVF       R0+2, 0
	MOVWF      _time2+2
	MOVF       R0+3, 0
	MOVWF      _time2+3
;Multiplos_Senssores.c,256 :: 		freq=1/(time2 * 1e-6);
	CALL       _longword2double+0
	MOVLW      189
	MOVWF      R4+0
	MOVLW      55
	MOVWF      R4+1
	MOVLW      6
	MOVWF      R4+2
	MOVLW      107
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVF       R0+0, 0
	MOVWF      R4+0
	MOVF       R0+1, 0
	MOVWF      R4+1
	MOVF       R0+2, 0
	MOVWF      R4+2
	MOVF       R0+3, 0
	MOVWF      R4+3
	MOVLW      0
	MOVWF      R0+0
	MOVLW      0
	MOVWF      R0+1
	MOVLW      0
	MOVWF      R0+2
	MOVLW      127
	MOVWF      R0+3
	CALL       _Div_32x32_FP+0
	CALL       _double2longword+0
	MOVF       R0+0, 0
	MOVWF      _freq+0
	MOVF       R0+1, 0
	MOVWF      _freq+1
	MOVF       R0+2, 0
	MOVWF      _freq+2
	MOVF       R0+3, 0
	MOVWF      _freq+3
;Multiplos_Senssores.c,258 :: 		}//end
L_end_Hertz:
	RETURN
; end of _Hertz
