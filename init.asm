; INIT.EXE (LFI), MIPS32 little-endian. Адрес = 0x79000000 + (файловое смещение - 0x74). Строки подставлены в комментариях (lui/addiu пары). Таблица тонких системных вызовов (заглушки по 12 байт) в конце .text около 0x79001588..0x79001880: имена не восстановлены, смысл по использованию (execlp/start process, putenv, sleep, insmod, mount, mknod, dlopen).
79000000: addiu   $sp, $sp, -0x20
79000004: sw      $ra, 0x14($sp)
79000008: jal     0x79001520
7900000c: nop     
79000010: lw      $ra, 0x14($sp)
79000014: addiu   $sp, $sp, 0x20
79000018: jr      $ra
7900001c: nop     
79000020: addiu   $sp, $sp, -0x48
79000024: sw      $s2, 0x40($sp)
79000028: addiu   $s2, $sp, 0x30
7900002c: sltiu   $a1, $a0, 1
79000030: sltiu   $v0, $s2, 1
79000034: or      $v1, $a1, $v0
79000038: sw      $ra, 0x44($sp)
7900003c: sw      $s1, 0x3c($sp)
79000040: sw      $s0, 0x38($sp)
79000044: sw      $zero, 0x30($sp)
79000048: sh      $zero, 0x20($sp)
7900004c: sh      $zero, 0x28($sp)
79000050: bnez    $v1, 0x79000110
79000054: addiu   $a1, $zero, -0x2c0
79000058: jal     0x79001690
7900005c: addiu   $a1, $zero, 2
79000060: bltz    $v0, 0x79000110
79000064: addiu   $a1, $zero, -0x2d0
79000068: ori     $a3, $zero, 0x910c
7900006c: move    $a0, $v0
79000070: addiu   $a1, $zero, 0x4bfd
79000074: addiu   $a2, $sp, 0x10
79000078: move    $s0, $v0
7900007c: sw      $a3, 0x10($sp)
79000080: sw      $zero, 0x14($sp)
79000084: jal     0x79001684
79000088: sw      $zero, 0x18($sp)
7900008c: bltz    $v0, 0x790000ec
79000090: addiu   $s1, $zero, -0x2f9
79000094: move    $a0, $s0
79000098: addiu   $a1, $zero, 0x4b42
7900009c: jal     0x79001684
790000a0: addiu   $a2, $sp, 0x20
790000a4: bltz    $v0, 0x790000ec
790000a8: addiu   $s1, $zero, -0x2fa
790000ac: lbu     $a0, 0x20($sp)
790000b0: bnez    $a0, 0x7900012c
790000b4: addiu   $s1, $sp, 0x28
790000b8: move    $a0, $s0
790000bc: addiu   $a1, $zero, 0x4b42
790000c0: jal     0x79001684
790000c4: move    $a2, $s1
790000c8: bltz    $v0, 0x79000134
790000cc: lbu     $a2, 0x28($sp)
790000d0: lbu     $v1, 0x29($sp)
790000d4: sb      $a2, 0x20($sp)
790000d8: beqz    $a2, 0x790000b8
790000dc: sb      $v1, 0x21($sp)
790000e0: andi    $t0, $v1, 0xff
790000e4: sw      $t0, ($s2)
790000e8: move    $s1, $zero
790000ec: bltz    $s0, 0x790000fc
790000f0: nop     
790000f4: jal     0x79001678
790000f8: move    $a0, $s0
790000fc: bltz    $s1, 0x79000110
79000100: move    $a1, $s1
79000104: lw      $t2, 0x30($sp)
79000108: addiu   $t1, $zero, -0x2f8
7900010c: movn    $a1, $t1, $t2
79000110: lw      $ra, 0x44($sp)
79000114: lw      $s2, 0x40($sp)
79000118: lw      $s1, 0x3c($sp)
7900011c: lw      $s0, 0x38($sp)
79000120: move    $v0, $a1
79000124: jr      $ra
79000128: addiu   $sp, $sp, 0x48
7900012c: b       0x790000e0
79000130: lbu     $v1, 0x21($sp)
79000134: b       0x790000ec
79000138: addiu   $s1, $zero, -0x2fa
7900013c: move    $a2, $a0
79000140: move    $a3, $zero
79000144: beqz    $a0, 0x79000198
79000148: move    $v0, $zero
7900014c: lbu     $a1, ($a0)
79000150: addiu   $a0, $a1, -0x30
79000154: andi    $v1, $a0, 0xff
79000158: sltiu   $v0, $v1, 0xa
7900015c: beqz    $v0, 0x79000198
79000160: move    $v0, $a3
79000164: addiu   $a2, $a2, 1
79000168: seb     $t3, $a1
7900016c: lbu     $a1, ($a2)
79000170: sll     $t6, $a3, 2
79000174: addu    $t5, $t6, $a3
79000178: addiu   $t4, $a1, -0x30
7900017c: andi    $a3, $t4, 0xff
79000180: sll     $t2, $t5, 1
79000184: addu    $t1, $t2, $t3
79000188: sltiu   $t0, $a3, 0xa
7900018c: bnez    $t0, 0x79000164
79000190: addiu   $a3, $t1, -0x30
79000194: move    $v0, $a3
79000198: jr      $ra
7900019c: nop     
790001a0: addiu   $sp, $sp, -0x50
790001a4: lui     $v0, 0x7900
790001a8: sw      $s0, 0x40($sp)
790001ac: addiu   $s0, $v0, 0x188c   ; "/dev/rtc"
790001b0: move    $a0, $s0
790001b4: addiu   $a1, $zero, 2
790001b8: sw      $s1, 0x44($sp)
790001bc: sw      $ra, 0x4c($sp)
790001c0: jal     0x79001690
790001c4: sw      $s2, 0x48($sp)
790001c8: lui     $a0, 0x7900
790001cc: lui     $a1, 0x7900
790001d0: move    $a3, $s0
790001d4: move    $s1, $v0
790001d8: addiu   $a0, $a0, 0x1898
790001dc: addiu   $a1, $a1, 0x18b4   ; "init.c"
790001e0: addiu   $s0, $zero, 1
790001e4: bltz    $v0, 0x790002ec
790001e8: addiu   $a2, $zero, 0xdd
790001ec: jal     0x7900171c
790001f0: nop     
790001f4: move    $a0, $s1
790001f8: addiu   $a2, $sp, 0x10
790001fc: addiu   $a1, $zero, 4
79000200: addiu   $v1, $zero, 0x7d0
79000204: move    $s2, $v0
79000208: sw      $v1, 0x10($sp)
7900020c: sw      $s0, 0x14($sp)
79000210: sw      $s0, 0x18($sp)
79000214: sw      $zero, 0x24($sp)
79000218: sw      $zero, 0x28($sp)
7900021c: sw      $zero, 0x2c($sp)
79000220: jal     0x79001684
79000224: sw      $zero, 0x30($sp)
79000228: addiu   $a1, $sp, 0x38
7900022c: addiu   $a0, $zero, 0xad
79000230: bnez    $v0, 0x790002c0
79000234: addiu   $a2, $zero, 1
79000238: lui     $t3, 0x7900
7900023c: sb      $s0, 4($s2)
79000240: lw      $v0, 0x2020($t3)
79000244: jalr    $v0
79000248: sb      $s0, 0x38($sp)
7900024c: lui     $t2, 0x7900
79000250: addiu   $a0, $t2, 0x18bc   ; "DRM_TIME_OFF"
79000254: move    $a1, $s2
79000258: jal     0x79001778
7900025c: addiu   $a2, $zero, 4
79000260: addiu   $a0, $sp, 0x10
79000264: move    $a1, $zero
79000268: jal     0x79001740
7900026c: addiu   $a2, $zero, 0x24
79000270: move    $a0, $s1
79000274: addiu   $a2, $sp, 0x10
79000278: jal     0x79001684
7900027c: addiu   $a1, $zero, 3
79000280: lui     $t1, 0x7900
79000284: lui     $t0, 0x7900
79000288: addiu   $a0, $t1, 0x18cc
7900028c: addiu   $a1, $t0, 0x18b4   ; "init.c"
79000290: bnez    $v0, 0x790002d4
79000294: addiu   $a2, $zero, 0xf8
79000298: jal     0x790017c4
7900029c: nop     
790002a0: jal     0x79001678
790002a4: move    $a0, $s1
790002a8: lw      $ra, 0x4c($sp)
790002ac: lw      $s2, 0x48($sp)
790002b0: lw      $s1, 0x44($sp)
790002b4: lw      $s0, 0x40($sp)
790002b8: jr      $ra
790002bc: addiu   $sp, $sp, 0x50
790002c0: lui     $a2, 0x7900
790002c4: lui     $a3, 0x7900
790002c8: addiu   $a1, $a2, 0x18b4   ; "init.c"
790002cc: addiu   $a0, $a3, 0x18f4
790002d0: addiu   $a2, $zero, 0xec
790002d4: jal     0x790016b0
790002d8: nop     
790002dc: jal     0x79001678
790002e0: move    $a0, $s1
790002e4: b       0x790002a8
790002e8: addiu   $v0, $zero, -1
790002ec: jal     0x790016b0
790002f0: nop     
790002f4: b       0x790002a8
790002f8: addiu   $v0, $zero, -1
790002fc: addiu   $sp, $sp, -0xe0
79000300: lui     $v0, 0x7900
79000304: sw      $s0, 0xb8($sp)
79000308: addiu   $s0, $v0, 0x188c   ; "/dev/rtc"
7900030c: move    $a0, $s0
79000310: addiu   $a1, $zero, 2
79000314: sw      $s6, 0xd0($sp)
79000318: sw      $ra, 0xd8($sp)
7900031c: sw      $s7, 0xd4($sp)
79000320: sw      $s5, 0xcc($sp)
79000324: sw      $s4, 0xc8($sp)
79000328: sw      $s3, 0xc4($sp)
7900032c: sw      $s2, 0xc0($sp)
79000330: sw      $s1, 0xbc($sp)
79000334: jal     0x79001690
79000338: sw      $zero, 0x30($sp)
7900033c: bltz    $v0, 0x790007b4
79000340: move    $s6, $v0
79000344: addiu   $s2, $sp, 0x38
79000348: move    $a0, $s2
7900034c: move    $a1, $zero
79000350: addiu   $a2, $zero, 0x1e
79000354: jal     0x79001740
79000358: addiu   $s4, $sp, 0x58
7900035c: move    $a0, $s4
79000360: move    $a1, $zero
79000364: jal     0x79001740
79000368: addiu   $a2, $zero, 0x1e
7900036c: lui     $v1, 0x7900
79000370: addiu   $a0, $v1, 0x191c   ; "TIME"
79000374: move    $a1, $s2
79000378: addiu   $a2, $zero, 0x1e
7900037c: jal     0x790017b8
79000380: addiu   $s5, $sp, 0x24
79000384: bltz    $v0, 0x7900067c
79000388: lb      $t1, 0x38($sp)
7900038c: addiu   $t0, $zero, 0x3a
79000390: move    $s0, $zero
79000394: beq     $t1, $t0, 0x790003c8
79000398: addiu   $s3, $sp, 0x10
7900039c: addiu   $a1, $zero, 0x3a
790003a0: move    $v1, $s3
790003a4: addiu   $s0, $s0, 1
790003a8: slti    $a0, $s0, 0x1e
790003ac: beqz    $a0, 0x79000484
790003b0: addiu   $v1, $v1, 1
790003b4: lb      $t2, 0x28($v1)
790003b8: bnel    $t2, $a1, 0x790003a8
790003bc: addiu   $s0, $s0, 1
790003c0: beqz    $a0, 0x79000488
790003c4: lui     $t4, 0x7900
790003c8: move    $a0, $s4
790003cc: move    $a1, $s2
790003d0: jal     0x79001734
790003d4: move    $a2, $s0
790003d8: addu    $t6, $s3, $s0
790003dc: move    $a0, $s4
790003e0: jal     0x7900013c
790003e4: sb      $zero, 0x48($t6)
790003e8: sltiu   $t5, $v0, 0x18
790003ec: bnez    $t5, 0x790003f8
790003f0: sw      $v0, ($s5)
790003f4: sw      $zero, ($s5)
790003f8: addiu   $s0, $s0, 1
790003fc: slti    $a0, $s0, 0x1e
79000400: beqz    $a0, 0x79000428
79000404: move    $s1, $s0
79000408: addu    $v1, $s3, $s0
7900040c: lb      $t7, 0x28($v1)
79000410: beqz    $t7, 0x7900049c
79000414: nop     
79000418: addiu   $s0, $s0, 1
7900041c: slti    $a0, $s0, 0x1e
79000420: bnez    $a0, 0x7900040c
79000424: addiu   $v1, $v1, 1
79000428: lui     $s1, 0x7900
7900042c: lui     $s0, 0x7900
79000430: addiu   $a0, $s1, 0x1924
79000434: addiu   $a1, $s0, 0x18b4   ; "init.c"
79000438: addiu   $a2, $zero, 0xb6
7900043c: jal     0x790016b0
79000440: nop     
79000444: bltz    $s6, 0x79000458
79000448: addiu   $v0, $zero, -1
7900044c: jal     0x79001678
79000450: move    $a0, $s6
79000454: addiu   $v0, $zero, -1
79000458: lw      $ra, 0xd8($sp)
7900045c: lw      $s7, 0xd4($sp)
79000460: lw      $s6, 0xd0($sp)
79000464: lw      $s5, 0xcc($sp)
79000468: lw      $s4, 0xc8($sp)
7900046c: lw      $s3, 0xc4($sp)
79000470: lw      $s2, 0xc0($sp)
79000474: lw      $s1, 0xbc($sp)
79000478: lw      $s0, 0xb8($sp)
7900047c: jr      $ra
79000480: addiu   $sp, $sp, 0xe0
79000484: lui     $t4, 0x7900
79000488: lui     $t3, 0x7900
7900048c: addiu   $a0, $t4, 0x1924
79000490: addiu   $a1, $t3, 0x18b4   ; "init.c"
79000494: b       0x7900043c
79000498: addiu   $a2, $zero, 0xa2
7900049c: beql    $a0, $zero, 0x7900042c
790004a0: lui     $s1, 0x7900
790004a4: slt     $s7, $s1, $s0
790004a8: beqz    $s7, 0x790006c4
790004ac: lui     $t9, 0x7900
790004b0: subu    $s0, $s0, $s1
790004b4: addu    $a1, $s2, $s1
790004b8: move    $a0, $s4
790004bc: jal     0x79001734
790004c0: move    $a2, $s0
790004c4: addu    $ra, $s3, $s0
790004c8: sb      $zero, 0x48($ra)
790004cc: jal     0x7900013c
790004d0: move    $a0, $s4
790004d4: sltiu   $s2, $v0, 0x3c
790004d8: bnez    $s2, 0x790004e4
790004dc: sw      $v0, 4($s5)
790004e0: sw      $zero, 4($s5)
790004e4: addiu   $s7, $sp, 0x78
790004e8: move    $a0, $s7
790004ec: move    $a1, $zero
790004f0: addiu   $a2, $zero, 0x1e
790004f4: addiu   $s4, $sp, 0x98
790004f8: jal     0x79001740
790004fc: sw      $zero, 8($s5)
79000500: lui     $s3, 0x7900
79000504: move    $a0, $s4
79000508: move    $a1, $zero
7900050c: jal     0x79001740
79000510: addiu   $a2, $zero, 0x1e
79000514: addiu   $a0, $s3, 0x196c   ; "DATE"
79000518: move    $a1, $s7
7900051c: addiu   $a2, $zero, 0x1e
79000520: jal     0x790017b8
79000524: addiu   $s3, $sp, 0x10
79000528: bltz    $v0, 0x790006e0
7900052c: addiu   $v0, $zero, 0x2d
79000530: lb      $a1, 0x78($sp)
79000534: beq     $a1, $v0, 0x79000568
79000538: move    $s0, $zero
7900053c: addiu   $a1, $zero, 0x2d
79000540: move    $v1, $s3
79000544: addiu   $s0, $s0, 1
79000548: slti    $a0, $s0, 0x1e
7900054c: beqz    $a0, 0x79000694
79000550: addiu   $v1, $v1, 1
79000554: lb      $a2, 0x68($v1)
79000558: bnel    $a2, $a1, 0x79000548
7900055c: addiu   $s0, $s0, 1
79000560: beqz    $a0, 0x79000698
79000564: lui     $a0, 0x7900
79000568: move    $a0, $s4
7900056c: move    $a1, $s7
79000570: jal     0x79001734
79000574: move    $a2, $s0
79000578: addu    $t0, $s3, $s0
7900057c: move    $a0, $s4
79000580: jal     0x7900013c
79000584: sb      $zero, 0x88($t0)
79000588: slti    $a3, $v0, 0x7d0
7900058c: beqz    $a3, 0x7900059c
79000590: sw      $v0, ($s3)
79000594: addiu   $t1, $zero, 0x7d0
79000598: sw      $t1, ($s3)
7900059c: addiu   $s1, $s0, 1
790005a0: slti    $a0, $s1, 0x1e
790005a4: beqz    $a0, 0x790006ac
790005a8: move    $s2, $s1
790005ac: addu    $a1, $s3, $s1
790005b0: lb      $t3, 0x68($a1)
790005b4: addiu   $t2, $zero, 0x2d
790005b8: beq     $t3, $t2, 0x790005e4
790005bc: nop     
790005c0: move    $v1, $a1
790005c4: addiu   $a1, $zero, 0x2d
790005c8: addiu   $s1, $s1, 1
790005cc: slti    $a0, $s1, 0x1e
790005d0: beqz    $a0, 0x790006ac
790005d4: addiu   $v1, $v1, 1
790005d8: lb      $t4, 0x68($v1)
790005dc: bnel    $t4, $a1, 0x790005cc
790005e0: addiu   $s1, $s1, 1
790005e4: beqz    $a0, 0x790006b0
790005e8: lui     $t6, 0x7900
790005ec: slt     $t7, $s2, $s1
790005f0: beqz    $t7, 0x79000798
790005f4: lui     $t9, 0x7900
790005f8: subu    $s5, $s1, $s2
790005fc: addu    $a1, $s7, $s2
79000600: move    $a0, $s4
79000604: move    $a2, $s5
79000608: jal     0x79001734
7900060c: addu    $s0, $s3, $s5
79000610: move    $a0, $s4
79000614: jal     0x7900013c
79000618: sb      $zero, 0x88($s0)
7900061c: addiu   $ra, $v0, -1
79000620: sltiu   $s2, $ra, 0xc
79000624: bnez    $s2, 0x79000634
79000628: sw      $v0, 4($s3)
7900062c: addiu   $v0, $zero, 1
79000630: sw      $v0, 4($s3)
79000634: addiu   $s0, $s1, 1
79000638: slti    $a0, $s0, 0x1e
7900063c: beqz    $a0, 0x79000664
79000640: move    $s1, $s0
79000644: addu    $v1, $s3, $s0
79000648: lb      $a1, 0x68($v1)
7900064c: beqz    $a1, 0x790006f8
79000650: nop     
79000654: addiu   $s0, $s0, 1
79000658: slti    $a0, $s0, 0x1e
7900065c: bnez    $a0, 0x79000648
79000660: addiu   $v1, $v1, 1
79000664: lui     $s7, 0x7900
79000668: lui     $s1, 0x7900
7900066c: addiu   $a0, $s7, 0x1924
79000670: addiu   $a1, $s1, 0x18b4   ; "init.c"
79000674: b       0x7900043c
79000678: addiu   $a2, $zero, 0x7b
7900067c: lui     $a2, 0x7900
79000680: lui     $a3, 0x7900
79000684: addiu   $a1, $a2, 0x18b4   ; "init.c"
79000688: addiu   $a0, $a3, 0x1974
7900068c: b       0x7900043c
79000690: addiu   $a2, $zero, 0x95
79000694: lui     $a0, 0x7900
79000698: lui     $v1, 0x7900
7900069c: addiu   $a0, $a0, 0x1924
790006a0: addiu   $a1, $v1, 0x18b4   ; "init.c"
790006a4: b       0x7900043c
790006a8: addiu   $a2, $zero, 0x52
790006ac: lui     $t6, 0x7900
790006b0: lui     $t5, 0x7900
790006b4: addiu   $a0, $t6, 0x1924
790006b8: addiu   $a1, $t5, 0x18b4   ; "init.c"
790006bc: b       0x7900043c
790006c0: addiu   $a2, $zero, 0x66
790006c4: lui     $t8, 0x7900
790006c8: addiu   $a0, $t9, 0x1944   ; "assert failed in file %s at line %d"
790006cc: addiu   $a1, $t8, 0x18b4   ; "init.c"
790006d0: jal     0x790016b0
790006d4: addiu   $a2, $zero, 0xb9
790006d8: b       0x790004b4
790006dc: subu    $s0, $s0, $s1
790006e0: lui     $s5, 0x7900
790006e4: lui     $s4, 0x7900
790006e8: addiu   $a0, $s5, 0x1974
790006ec: addiu   $a1, $s4, 0x18b4   ; "init.c"
790006f0: b       0x7900043c
790006f4: addiu   $a2, $zero, 0x45
790006f8: beql    $a0, $zero, 0x79000668
790006fc: lui     $s7, 0x7900
79000700: slt     $a2, $s1, $s0
79000704: beqz    $a2, 0x790007fc
79000708: lui     $v1, 0x7900
7900070c: subu    $s2, $s0, $s1
79000710: move    $a0, $s4
79000714: addu    $a1, $s7, $s1
79000718: jal     0x79001734
7900071c: move    $a2, $s2
79000720: addu    $t0, $s3, $s2
79000724: move    $a0, $s4
79000728: jal     0x7900013c
7900072c: sb      $zero, 0x88($t0)
79000730: addiu   $a3, $v0, -1
79000734: sltiu   $s4, $a3, 0x1f
79000738: bnez    $s4, 0x79000748
7900073c: sw      $v0, 8($s3)
79000740: addiu   $t1, $zero, 1
79000744: sw      $t1, 8($s3)
79000748: move    $a0, $s6
7900074c: addiu   $a1, $zero, 8
79000750: addiu   $a2, $sp, 0x10
79000754: jal     0x79001684
79000758: sb      $zero, 0x10($s3)
7900075c: bnez    $v0, 0x790007d8
79000760: lui     $t3, 0x7900
79000764: jal     0x79001678
79000768: move    $a0, $s6
7900076c: lui     $t5, 0x7900
79000770: lw      $t4, 0x2014($t5)
79000774: addiu   $s6, $zero, 1
79000778: beq     $t4, $s6, 0x79000788
7900077c: nop     
79000780: b       0x79000458
79000784: move    $v0, $zero
79000788: jal     0x790001a0
7900078c: nop     
79000790: b       0x79000458
79000794: move    $v0, $zero
79000798: lui     $t8, 0x7900
7900079c: addiu   $a0, $t9, 0x1944   ; "assert failed in file %s at line %d"
790007a0: addiu   $a1, $t8, 0x18b4   ; "init.c"
790007a4: jal     0x790016b0
790007a8: addiu   $a2, $zero, 0x69
790007ac: b       0x790005fc
790007b0: subu    $s5, $s1, $s2
790007b4: lui     $a0, 0x7900
790007b8: lui     $a1, 0x7900
790007bc: addiu   $a0, $a0, 0x1898
790007c0: addiu   $a1, $a1, 0x18b4   ; "init.c"
790007c4: move    $a3, $s0
790007c8: jal     0x790016b0
790007cc: addiu   $a2, $zero, 0x10c
790007d0: b       0x79000444
790007d4: nop     
790007d8: lui     $t2, 0x7900
790007dc: lui     $s3, 0x7900
790007e0: addiu   $a0, $t3, 0x1994   ; "ERROR(errno=)-%s,%d,%s--- ioctl rtc RTC_RESET fail"
790007e4: addiu   $a1, $t2, 0x18b4   ; "init.c"
790007e8: addiu   $a3, $s3, 0x17d4   ; "set_default_date_time"
790007ec: jal     0x7900176c
790007f0: addiu   $a2, $zero, 0x118
790007f4: b       0x79000444
790007f8: nop     
790007fc: lui     $a0, 0x7900
79000800: addiu   $a0, $a0, 0x1944   ; "assert failed in file %s at line %d"
79000804: addiu   $a1, $v1, 0x18b4   ; "init.c"
79000808: jal     0x790016b0
7900080c: addiu   $a2, $zero, 0x7e
79000810: b       0x79000710
79000814: subu    $s2, $s0, $s1
79000818: addiu   $sp, $sp, -0x268
7900081c: lui     $a0, 0x7900
79000820: addiu   $a2, $sp, 0x234
79000824: addiu   $v1, $zero, 4
79000828: addiu   $v0, $zero, 9
7900082c: addiu   $a0, $a0, 0x19c8   ; "vram.ko"
79000830: move    $a1, $zero
79000834: sw      $ra, 0x260($sp)
79000838: sw      $s7, 0x25c($sp)
7900083c: sw      $s6, 0x258($sp)
79000840: sw      $s5, 0x254($sp)
79000844: sw      $s4, 0x250($sp)
79000848: sw      $s3, 0x24c($sp)
7900084c: sw      $s2, 0x248($sp)
79000850: sw      $s1, 0x244($sp)
79000854: sw      $s0, 0x240($sp)
79000858: sw      $a2, 0x18($sp)
7900085c: sw      $v1, 0x20($sp)
79000860: sw      $v0, 0x24($sp)
79000864: sw      $zero, 0x234($sp)
79000868: sw      $zero, 0x1c($sp)
7900086c: jal     0x790016ec
79000870: sw      $zero, 0x2c($sp)
79000874: bltz    $v0, 0x79000fc4
79000878: lui     $t4, 0x7900
7900087c: jal     0x7900174c
79000880: addiu   $a0, $t4, 0x19d0   ; "set_fwinfo"
79000884: lui     $t3, 0x7900
79000888: lui     $s0, 0x7900
7900088c: addiu   $a0, $t3, 0x19dc   ; "get_fwinfo"
79000890: jal     0x7900174c
79000894: sw      $v0, 0x2020($s0)
79000898: lw      $t2, 0x2020($s0)
7900089c: lui     $s3, 0x7900
790008a0: sltiu   $t1, $t2, -0x4e1f
790008a4: xori    $t0, $t1, 1
790008a8: move    $a3, $v0
790008ac: sw      $v0, 0x201c($s3)
790008b0: bnez    $t0, 0x79000f9c
790008b4: move    $s2, $s3
790008b8: lui     $s1, 0x7900
790008bc: lui     $t7, 0x7900
790008c0: addiu   $s7, $s1, 0x18b4   ; "init.c"
790008c4: addiu   $s4, $t7, 0x1944   ; "assert failed in file %s at line %d"
790008c8: sltiu   $s6, $a3, -0x4e1f
790008cc: xori    $s5, $s6, 1
790008d0: bnez    $s5, 0x79000f88
790008d4: move    $a0, $s4
790008d8: addiu   $a0, $zero, 0xb0
790008dc: addiu   $a1, $sp, 0x30
790008e0: jalr    $a3
790008e4: addiu   $a2, $zero, 0x10
790008e8: addiu   $s1, $sp, 0x50
790008ec: lw      $v0, 0x201c($s2)
790008f0: addiu   $a0, $zero, 0x20
790008f4: move    $a1, $s1
790008f8: jalr    $v0
790008fc: addiu   $a2, $zero, 0x80
79000900: lui     $ra, 0x7900
79000904: addiu   $a0, $ra, 0x19e8   ; "set_ddr_param4vdd"
79000908: jal     0x7900174c
7900090c: nop     
79000910: sltiu   $t9, $v0, -0x4e1f
79000914: xori    $t8, $t9, 1
79000918: bnez    $t8, 0x79000f70
7900091c: move    $s0, $v0
79000920: move    $a0, $s1
79000924: jalr    $s0
79000928: addiu   $a1, $zero, 0x80
7900092c: lui     $a0, 0x7900
79000930: jal     0x7900174c
79000934: addiu   $a0, $a0, 0x19fc   ; "set_clktrees"
79000938: sltiu   $a2, $v0, -0x4e1f
7900093c: xori    $v1, $a2, 1
79000940: bnez    $v1, 0x79000f58
79000944: move    $s1, $v0
79000948: lw      $t0, 0x30($sp)
7900094c: lui     $t1, 0x7900
79000950: ext     $a3, $t0, 4, 4
79000954: move    $a1, $s7
79000958: addiu   $a0, $t1, 0x1a0c
7900095c: jal     0x790016b0
79000960: addiu   $a2, $zero, 0x167
79000964: lw      $a3, 0x30($sp)
79000968: ext     $a1, $a3, 4, 4
7900096c: bnez    $a1, 0x79000f34
79000970: addiu   $t1, $sp, 0xd0
79000974: lui     $s2, 0x7900
79000978: addiu   $a2, $s2, 0x17fc
7900097c: move    $a3, $t1
79000980: addiu   $t0, $a2, 0x70
79000984: lw      $t4, ($a2)
79000988: lw      $t3, 4($a2)
7900098c: lw      $s0, 8($a2)
79000990: lw      $t2, 0xc($a2)
79000994: addiu   $a2, $a2, 0x10
79000998: sw      $t4, ($a3)
7900099c: sw      $t3, 4($a3)
790009a0: sw      $s0, 8($a3)
790009a4: sw      $t2, 0xc($a3)
790009a8: bne     $a2, $t0, 0x79000984
790009ac: addiu   $a3, $a3, 0x10
790009b0: lw      $t6, 4($a2)
790009b4: lw      $t5, ($a2)
790009b8: sw      $t6, 4($a3)
790009bc: sw      $t5, ($a3)
790009c0: move    $a0, $t1
790009c4: addiu   $a1, $zero, 0x78
790009c8: jalr    $s1
790009cc: nop     
790009d0: lui     $t8, 0x7900
790009d4: jal     0x7900174c
790009d8: addiu   $a0, $t8, 0x1a24   ; "do_dvfs_mdfyclks_enable"
790009dc: sltiu   $s1, $v0, -0x4e1f
790009e0: xori    $t7, $s1, 1
790009e4: bnez    $t7, 0x79000f1c
790009e8: move    $s0, $v0
790009ec: lw      $v1, 0x30($sp)
790009f0: jalr    $s0
790009f4: andi    $a0, $v1, 1
790009f8: lui     $v0, 0x7900
790009fc: jal     0x7900174c
79000a00: addiu   $a0, $v0, 0x1a3c   ; "do_dvfs_uview_enable"
79000a04: sltiu   $ra, $v0, -0x4e1f
79000a08: xori    $t9, $ra, 1
79000a0c: bnez    $t9, 0x79000f04
79000a10: move    $s0, $v0
79000a14: lw      $a3, 0x30($sp)
79000a18: jalr    $s0
79000a1c: ext     $a0, $a3, 1, 1
79000a20: lw      $s2, 0x201c($s3)
79000a24: addiu   $a0, $zero, 0xc0
79000a28: addiu   $a1, $sp, 0x40
79000a2c: jalr    $s2
79000a30: addiu   $a2, $zero, 0x10
79000a34: lw      $a1, 0x40($sp)
79000a38: addiu   $a2, $zero, 3
79000a3c: andi    $a0, $a1, 3
79000a40: beq     $a0, $a2, 0x790010f8
79000a44: lui     $t7, 0x7900
79000a48: addiu   $s5, $t7, 0x1a54   ; "/dev/vram"
79000a4c: move    $a0, $s5
79000a50: addiu   $a1, $zero, 0x2000
79000a54: jal     0x790016e0
79000a58: addiu   $a2, $zero, 0x100
79000a5c: bltzl   $v0, 0x790010e8
79000a60: lui     $s3, 0x7900
79000a64: lui     $s1, 0x7900
79000a68: addiu   $a0, $s1, 0x1a7c   ; "fs.ko"
79000a6c: jal     0x790016ec
79000a70: move    $a1, $zero
79000a74: bltz    $v0, 0x790010d8
79000a78: lui     $t8, 0x7900
79000a7c: move    $a0, $s5
79000a80: move    $a1, $zero
79000a84: jal     0x79001690
79000a88: move    $a2, $zero
79000a8c: bltz    $v0, 0x790010c4
79000a90: move    $s0, $v0
79000a94: move    $a0, $v0
79000a98: move    $a1, $zero
79000a9c: jal     0x79001684
79000aa0: addiu   $a2, $sp, 0x18
79000aa4: bltz    $v0, 0x790010a8
79000aa8: lui     $ra, 0x7900
79000aac: jal     0x79001678
79000ab0: move    $a0, $s0
79000ab4: lui     $v0, 0x7900
79000ab8: addiu   $s0, $v0, 0x1ac0   ; "/dev/flasha"
79000abc: move    $a0, $s0
79000ac0: addiu   $a1, $zero, 0x6000
79000ac4: jal     0x790016e0
79000ac8: addiu   $a2, $zero, 0x130
79000acc: bltz    $v0, 0x79001098
79000ad0: lui     $v1, 0x7900
79000ad4: lui     $a2, 0x7900
79000ad8: addiu   $s1, $a2, 0x1acc   ; "/mnt/diska"
79000adc: move    $a0, $s1
79000ae0: jal     0x7900166c
79000ae4: move    $a1, $zero
79000ae8: bltz    $v0, 0x79001084
79000aec: lui     $s2, 0x7900
79000af0: move    $a1, $s1
79000af4: move    $a0, $s0
79000af8: addiu   $a2, $s2, 0x1ad8   ; "fat"
79000afc: move    $a3, $zero
79000b00: jal     0x790016d4
79000b04: sw      $zero, 0x10($sp)
79000b08: bltz    $v0, 0x79001064
79000b0c: move    $s1, $v0
79000b10: lui     $s0, 0x7900
79000b14: addiu   $a0, $s0, 0x1adc   ; "/dev/mtpdrm"
79000b18: addiu   $a1, $zero, 0x2000
79000b1c: addiu   $a2, $zero, 0x3d00
79000b20: jal     0x790016e0
79000b24: lui     $s4, 0x7900
79000b28: addiu   $a0, $s4, 0x1ae8   ; "/dev/tunnel"
79000b2c: addiu   $a1, $zero, 0x2000
79000b30: jal     0x790016e0
79000b34: addiu   $a2, $zero, 0x3c00
79000b38: lui     $t2, 0x7900
79000b3c: addiu   $s6, $t2, 0x188c   ; "/dev/rtc"
79000b40: ori     $a2, $zero, 0xe600
79000b44: move    $a0, $s6
79000b48: jal     0x790016e0
79000b4c: addiu   $a1, $zero, 0x2000
79000b50: lui     $t1, 0x7900
79000b54: addiu   $a0, $t1, 0x1af4   ; "/mnt/diska/sys"
79000b58: jal     0x7900166c
79000b5c: addiu   $a1, $zero, 0x309
79000b60: lui     $t0, 0x7900
79000b64: addiu   $a0, $t0, 0x1b04   ; "apconfig.so"
79000b68: jal     0x790016f8
79000b6c: addiu   $a1, $zero, 2
79000b70: lui     $s4, 0x7900
79000b74: lui     $a3, 0x7900
79000b78: sw      $v0, 0x2018($s4)
79000b7c: beqz    $v0, 0x79000d94
79000b80: addiu   $a0, $a3, 0x1b10   ; "open apconfig.so fail!"
79000b84: lui     $t3, 0x7900
79000b88: addiu   $a0, $t3, 0x1b28   ; "/mnt/sdisk/amtp.ko"
79000b8c: move    $a1, $zero
79000b90: jal     0x79001690
79000b94: move    $a2, $zero
79000b98: bltz    $v0, 0x79000ee0
79000b9c: addiu   $t4, $zero, 1
79000ba0: lui     $s2, 0x7900
79000ba4: move    $a0, $v0
79000ba8: jal     0x79001678
79000bac: sw      $t4, 0x2014($s2)
79000bb0: lw      $t6, 0x234($sp)
79000bb4: addiu   $t5, $zero, -1
79000bb8: beq     $t6, $t5, 0x79000df4
79000bbc: lui     $ra, 0x7900
79000bc0: jal     0x790017a8
79000bc4: nop     
79000bc8: bltz    $v0, 0x79000dcc
79000bcc: lui     $t0, 0x7900
79000bd0: lui     $t1, 0x7900
79000bd4: addiu   $s0, $t1, 0x1b3c   ; "UPGRADE_FLAG"
79000bd8: move    $a0, $s0
79000bdc: addiu   $a1, $sp, 0x238
79000be0: addiu   $a2, $zero, 4
79000be4: jal     0x790017b8
79000be8: sw      $zero, 0x238($sp)
79000bec: bltz    $v0, 0x79000bfc
79000bf0: lw      $t2, 0x238($sp)
79000bf4: beqz    $t2, 0x79000c14
79000bf8: move    $a0, $s6
79000bfc: move    $a0, $s0
79000c00: addiu   $a1, $sp, 0x238
79000c04: addiu   $a2, $zero, 4
79000c08: jal     0x79001778
79000c0c: sw      $zero, 0x238($sp)
79000c10: move    $a0, $s6
79000c14: jal     0x79001690
79000c18: addiu   $a1, $zero, 2
79000c1c: bltz    $v0, 0x79000d30
79000c20: move    $s1, $v0
79000c24: move    $a0, $v0
79000c28: addiu   $a1, $zero, 7
79000c2c: jal     0x79001684
79000c30: move    $a2, $zero
79000c34: move    $s5, $v0
79000c38: jal     0x79001678
79000c3c: move    $a0, $s1
79000c40: bltz    $s5, 0x79000d4c
79000c44: nop     
79000c48: lw      $t3, 0x2014($s2)
79000c4c: addiu   $s2, $zero, 1
79000c50: beq     $t3, $s2, 0x79000ce0
79000c54: nop     
79000c58: jal     0x790016bc
79000c5c: addiu   $a0, $zero, 0x400
79000c60: beqz    $v0, 0x79001000
79000c64: move    $s0, $v0
79000c68: lui     $t9, 0x7900
79000c6c: addiu   $a0, $t9, 0x1b84   ; "env"
79000c70: move    $a1, $v0
79000c74: jal     0x790017b8
79000c78: addiu   $a2, $zero, 0x400
79000c7c: bltz    $v0, 0x79000fec
79000c80: lui     $ra, 0x7900
79000c84: jal     0x790015ac
79000c88: move    $a0, $s0
79000c8c: beqz    $s0, 0x79000ca0
79000c90: lw      $a0, 0x2018($s4)
79000c94: jal     0x790016c8
79000c98: move    $a0, $s0
79000c9c: lw      $a0, 0x2018($s4)
79000ca0: bnez    $a0, 0x79000cd0
79000ca4: lui     $s4, 0x7900
79000ca8: addiu   $a0, $s4, 0x1ba0   ; "manager.app"
79000cac: move    $a1, $a0
79000cb0: jal     0x79001588
79000cb4: move    $a2, $zero
79000cb8: jal     0x79001660
79000cbc: addiu   $a0, $zero, 0xa
79000cc0: jal     0x79001660
79000cc4: addiu   $a0, $zero, 0xa
79000cc8: b       0x79000cb8
79000ccc: nop     
79000cd0: jal     0x79001704
79000cd4: nop     
79000cd8: b       0x79000cac
79000cdc: addiu   $a0, $s4, 0x1ba0   ; "manager.app"
79000ce0: jal     0x7900171c
79000ce4: nop     
79000ce8: lui     $t4, 0x7900
79000cec: addiu   $s1, $t4, 0x18bc   ; "DRM_TIME_OFF"
79000cf0: move    $a0, $s1
79000cf4: move    $a1, $v0
79000cf8: addiu   $a2, $zero, 4
79000cfc: jal     0x790017b8
79000d00: move    $s0, $v0
79000d04: bltz    $v0, 0x79000d5c
79000d08: lui     $t5, 0x7900
79000d0c: lw      $v0, 0x201c($s3)
79000d10: addiu   $a0, $zero, 0xad
79000d14: sb      $zero, 0x230($sp)
79000d18: addiu   $a1, $sp, 0x230
79000d1c: jalr    $v0
79000d20: addiu   $a2, $zero, 1
79000d24: lbu     $s7, 0x230($sp)
79000d28: b       0x79000c58
79000d2c: sb      $s7, 4($s0)
79000d30: lui     $s0, 0x7900
79000d34: lui     $s6, 0x7900
79000d38: addiu   $a0, $s0, 0x1bec   ; "ERROR(errno=)-%s,%d,%s--- open rtc fail"
79000d3c: addiu   $a3, $s6, 0x17ec   ; "check_date_time"
79000d40: move    $a1, $s7
79000d44: jal     0x7900176c
79000d48: addiu   $a2, $zero, 0x136
79000d4c: jal     0x790002fc
79000d50: nop     
79000d54: b       0x79000c4c
79000d58: lw      $t3, 0x2014($s2)
79000d5c: addiu   $a0, $t5, 0x1bac
79000d60: move    $a1, $s7
79000d64: jal     0x790016b0
79000d68: addiu   $a2, $zero, 0x28b
79000d6c: jal     0x790001a0
79000d70: nop     
79000d74: move    $a0, $s1
79000d78: move    $a1, $s0
79000d7c: jal     0x790017b8
79000d80: addiu   $a2, $zero, 4
79000d84: bgez    $v0, 0x79000d10
79000d88: lw      $v0, 0x201c($s3)
79000d8c: lui     $s3, 0x7900
79000d90: addiu   $a0, $s3, 0x1c18   ; "reset drm time failure!!!"
79000d94: jal     0x790016b0
79000d98: nop     
79000d9c: lui     $t7, 0x7900
79000da0: addiu   $a0, $t7, 0x1c34
79000da4: move    $a1, $s7
79000da8: jal     0x790016b0
79000dac: addiu   $a2, $zero, 0x29e
79000db0: lui     $t6, 0x7900
79000db4: addiu   $a0, $t6, 0x1c60
79000db8: move    $a1, $s7
79000dbc: jal     0x790016b0
79000dc0: addiu   $a2, $zero, 0x2aa
79000dc4: b       0x79000ca0
79000dc8: lw      $a0, 0x2018($s4)
79000dcc: addiu   $a0, $t0, 0x1b4c
79000dd0: move    $a1, $s7
79000dd4: jal     0x790016b0
79000dd8: addiu   $a2, $zero, 0x26f
79000ddc: jal     0x79001788
79000de0: nop     
79000de4: bgez    $v0, 0x79000bd4
79000de8: lui     $t1, 0x7900
79000dec: b       0x79000da0
79000df0: lui     $t7, 0x7900
79000df4: addiu   $a0, $ra, 0x1b3c   ; "UPGRADE_FLAG"
79000df8: addiu   $t9, $zero, 1
79000dfc: addiu   $a1, $sp, 0x238
79000e00: addiu   $a2, $zero, 4
79000e04: jal     0x79001778
79000e08: sw      $t9, 0x238($sp)
79000e0c: jal     0x790002fc
79000e10: nop     
79000e14: lui     $t8, 0x7900
79000e18: ori     $t7, $zero, 0x910c
79000e1c: addiu   $a0, $t8, 0x1c84   ; "libmdrm.so"
79000e20: addiu   $a1, $zero, 2
79000e24: sw      $t7, 0x220($sp)
79000e28: sw      $zero, 0x224($sp)
79000e2c: jal     0x790016f8
79000e30: sw      $zero, 0x228($sp)
79000e34: beqz    $v0, 0x7900104c
79000e38: move    $s0, $v0
79000e3c: lui     $v1, 0x7900
79000e40: addiu   $a1, $v1, 0x1c90   ; "amtp_wmdrmpd_command"
79000e44: jal     0x79001710
79000e48: move    $a0, $v0
79000e4c: beqz    $v0, 0x79001040
79000e50: lui     $a2, 0x7900
79000e54: jalr    $v0
79000e58: addiu   $a0, $sp, 0x220
79000e5c: lui     $s1, 0x7900
79000e60: bnez    $v0, 0x79000ef0
79000e64: addiu   $a0, $s1, 0x1cc4   ; "amtp_cmd error %d"
79000e68: lui     $a0, 0x7900
79000e6c: addiu   $a1, $a0, 0x1cd8   ; "/mnt/sdisk/HDSFrame.hds"
79000e70: jal     0x79001798
79000e74: move    $a0, $s5
79000e78: bltz    $v0, 0x79000eec
79000e7c: lui     $a1, 0x7900
79000e80: jal     0x79001704
79000e84: move    $a0, $s0
79000e88: move    $a0, $s5
79000e8c: move    $a1, $zero
79000e90: move    $a2, $zero
79000e94: jal     0x79001690
79000e98: sw      $zero, 0x234($sp)
79000e9c: bltz    $v0, 0x79001014
79000ea0: move    $s0, $v0
79000ea4: addiu   $a2, $sp, 0x18
79000ea8: move    $a0, $v0
79000eac: addiu   $a1, $zero, 1
79000eb0: jal     0x79001684
79000eb4: sw      $zero, 0x1c($sp)
79000eb8: move    $a0, $s0
79000ebc: addiu   $a3, $zero, 4
79000ec0: addiu   $a1, $zero, 1
79000ec4: addiu   $a2, $sp, 0x18
79000ec8: jal     0x79001684
79000ecc: sw      $a3, 0x1c($sp)
79000ed0: jal     0x79001678
79000ed4: move    $a0, $s0
79000ed8: b       0x79000c14
79000edc: move    $a0, $s6
79000ee0: lui     $s2, 0x7900
79000ee4: b       0x79000bb0
79000ee8: sw      $zero, 0x2014($s2)
79000eec: addiu   $a0, $a1, 0x1cf0   ; "Clear HDS region error %d"
79000ef0: move    $a1, $v0
79000ef4: jal     0x790016b0
79000ef8: nop     
79000efc: b       0x79000e80
79000f00: nop     
79000f04: move    $a0, $s4
79000f08: move    $a1, $s7
79000f0c: jal     0x790016b0
79000f10: addiu   $a2, $zero, 0x184
79000f14: b       0x79000a18
79000f18: lw      $a3, 0x30($sp)
79000f1c: move    $a0, $s4
79000f20: move    $a1, $s7
79000f24: jal     0x790016b0
79000f28: addiu   $a2, $zero, 0x17e
79000f2c: b       0x790009f0
79000f30: lw      $v1, 0x30($sp)
79000f34: addiu   $s5, $sp, 0x148
79000f38: lw      $s6, 0x201c($s2)
79000f3c: addiu   $a0, $zero, 0x110
79000f40: move    $a1, $s5
79000f44: jalr    $s6
79000f48: addiu   $a2, $zero, 0xc0
79000f4c: move    $a0, $s5
79000f50: b       0x790009c8
79000f54: addiu   $a1, $zero, 0xc0
79000f58: move    $a0, $s4
79000f5c: move    $a1, $s7
79000f60: jal     0x790016b0
79000f64: addiu   $a2, $zero, 0x165
79000f68: b       0x7900094c
79000f6c: lw      $t0, 0x30($sp)
79000f70: move    $a0, $s4
79000f74: move    $a1, $s7
79000f78: jal     0x790016b0
79000f7c: addiu   $a2, $zero, 0x15d
79000f80: b       0x79000924
79000f84: move    $a0, $s1
79000f88: move    $a1, $s7
79000f8c: jal     0x790016b0
79000f90: addiu   $a2, $zero, 0x1c5
79000f94: b       0x790008d8
79000f98: lw      $a3, 0x201c($s2)
79000f9c: lui     $t6, 0x7900
79000fa0: lui     $t5, 0x7900
79000fa4: addiu   $s4, $t6, 0x1944   ; "assert failed in file %s at line %d"
79000fa8: addiu   $s7, $t5, 0x18b4   ; "init.c"
79000fac: move    $a0, $s4
79000fb0: move    $a1, $s7
79000fb4: jal     0x790016b0
79000fb8: addiu   $a2, $zero, 0x1c4
79000fbc: b       0x790008c8
79000fc0: lw      $a3, 0x201c($s3)
79000fc4: lui     $a3, 0x7900
79000fc8: lui     $a1, 0x7900
79000fcc: addiu   $s7, $a3, 0x18b4   ; "init.c"
79000fd0: addiu   $a0, $a1, 0x1d0c
79000fd4: addiu   $a2, $zero, 0x1be
79000fd8: move    $a1, $s7
79000fdc: jal     0x790016b0
79000fe0: nop     
79000fe4: b       0x79000d9c
79000fe8: lui     $s4, 0x7900
79000fec: addiu   $a0, $ra, 0x1b88   ; "get config CFG_ENV!"
79000ff0: jal     0x790016b0
79000ff4: nop     
79000ff8: b       0x79000c8c
79000ffc: nop     
79001000: lui     $t8, 0x7900
79001004: jal     0x790016b0
79001008: addiu   $a0, $t8, 0x1d30   ; "malloc fail!"
7900100c: b       0x79000ca0
79001010: lw      $a0, 0x2018($s4)
79001014: lui     $s5, 0x7900
79001018: addiu   $a0, $s5, 0x1d40
7900101c: move    $a1, $s7
79001020: jal     0x790016b0
79001024: addiu   $a2, $zero, 0x261
79001028: bltzl   $s0, 0x79000da0
7900102c: lui     $t7, 0x7900
79001030: jal     0x79001678
79001034: move    $a0, $s0
79001038: b       0x79000da0
7900103c: lui     $t7, 0x7900
79001040: addiu   $a0, $a2, 0x1ca8   ; " dlsym amtp_cmd error %d"
79001044: b       0x79000ef4
79001048: move    $a1, $s1
7900104c: lui     $v0, 0x7900
79001050: addiu   $a0, $v0, 0x1d64   ; " dlopen libmdrm error %d"
79001054: jal     0x790016b0
79001058: move    $a1, $s1
7900105c: b       0x79000e8c
79001060: move    $a0, $s5
79001064: lui     $a1, 0x7900
79001068: addiu   $a0, $a1, 0x1d80
7900106c: move    $a3, $v0
79001070: move    $a1, $s7
79001074: jal     0x790016b0
79001078: addiu   $a2, $zero, 0x1fc
7900107c: b       0x79000d9c
79001080: lui     $s4, 0x7900
79001084: lui     $a0, 0x7900
79001088: addiu   $a0, $a0, 0x1da0
7900108c: move    $a1, $s7
79001090: b       0x79000fdc
79001094: addiu   $a2, $zero, 0x1f1
79001098: addiu   $a0, $v1, 0x1a60
7900109c: move    $a1, $s7
790010a0: b       0x79000fdc
790010a4: addiu   $a2, $zero, 0x1eb
790010a8: addiu   $a0, $ra, 0x1aa4
790010ac: move    $a1, $s7
790010b0: addiu   $a2, $zero, 0x1e1
790010b4: jal     0x790016b0
790010b8: lui     $s4, 0x7900
790010bc: b       0x79001028
790010c0: nop     
790010c4: lui     $t9, 0x7900
790010c8: addiu   $a0, $t9, 0x1d40
790010cc: move    $a1, $s7
790010d0: b       0x790010b4
790010d4: addiu   $a2, $zero, 0x1db
790010d8: addiu   $a0, $t8, 0x1a84
790010dc: move    $a1, $s7
790010e0: b       0x79000fdc
790010e4: addiu   $a2, $zero, 0x1d4
790010e8: addiu   $a0, $s3, 0x1a60
790010ec: move    $a1, $s7
790010f0: b       0x79000fdc
790010f4: addiu   $a2, $zero, 0x1cd
790010f8: lui     $t2, 0x7900
790010fc: jal     0x7900174c
79001100: addiu   $a0, $t2, 0x1dbc   ; "ostasksw_debug_cfg"
79001104: sltiu   $t1, $v0, -0x4e1f
79001108: xori    $t0, $t1, 1
7900110c: beqz    $t0, 0x79001124
79001110: move    $s1, $v0
79001114: move    $a0, $s4
79001118: move    $a1, $s7
7900111c: jal     0x790016b0
79001120: addiu   $a2, $zero, 0x196
79001124: lw      $s6, 0x40($sp)
79001128: ext     $t6, $s6, 1, 1
7900112c: ext     $s5, $s6, 0, 1
79001130: sb      $s5, 0x208($sp)
79001134: sb      $t6, 0x209($sp)
79001138: di      $s4
7900113c: ehb     
79001140: lbu     $t5, 0x41($sp)
79001144: lbu     $t4, 0x42($sp)
79001148: addiu   $t3, $zero, 1
7900114c: addiu   $s0, $zero, 0xf
79001150: addiu   $a1, $sp, 0x210
79001154: move    $a0, $zero
79001158: sb      $t5, 0x210($sp)
7900115c: sb      $t3, 0x219($sp)
79001160: sb      $t4, 0x218($sp)
79001164: sb      $t3, 0x211($sp)
79001168: sb      $s0, 0x21a($sp)
7900116c: jal     0x79001760
79001170: sb      $s0, 0x212($sp)
79001174: addiu   $a0, $zero, 1
79001178: jal     0x79001760
7900117c: addiu   $a1, $sp, 0x218
79001180: mfc0    $at, $t4, 0
79001184: ins     $at, $s4, 0, 1
79001188: mtc0    $at, $t4, 0
7900118c: ehb     
79001190: jalr    $s1
79001194: addiu   $a0, $sp, 0x208
79001198: b       0x79000a48
7900119c: lui     $t7, 0x7900
790011a0: addiu   $sp, $sp, -0x20
790011a4: sw      $ra, 0x1c($sp)
790011a8: sw      $fp, 0x18($sp)
790011ac: move    $fp, $sp
790011b0: lui     $v0, 0x7900
790011b4: addiu   $v0, $v0, 0x200c
790011b8: sw      $v0, 0x10($fp)
790011bc: lw      $v0, 0x10($fp)
790011c0: lw      $v0, ($v0)
790011c4: beqz    $v0, 0x790011f0
790011c8: nop     
790011cc: lw      $v0, 0x10($fp)
790011d0: lw      $v0, ($v0)
790011d4: jalr    $v0
790011d8: nop     
790011dc: lw      $v0, 0x10($fp)
790011e0: addiu   $v0, $v0, 4
790011e4: sw      $v0, 0x10($fp)
790011e8: b       0x790011bc
790011ec: nop     
790011f0: move    $sp, $fp
790011f4: lw      $ra, 0x1c($sp)
790011f8: lw      $fp, 0x18($sp)
790011fc: addiu   $sp, $sp, 0x20
79001200: jr      $ra
79001204: nop     
79001208: jr      $ra
7900120c: move    $v0, $zero
79001210: addiu   $sp, $sp, -0x20
79001214: sw      $ra, 0x1c($sp)
79001218: sw      $s1, 0x14($sp)
7900121c: sw      $s2, 0x18($sp)
79001220: jal     0x790015a0
79001224: sw      $s0, 0x10($sp)
79001228: jal     0x790015c4
7900122c: move    $a0, $v0
79001230: beqz    $v0, 0x790012e0
79001234: move    $s1, $zero
79001238: lw      $s2, 0x60($v0)
7900123c: beqz    $s2, 0x79001264
79001240: lui     $v1, 0x7900
79001244: lw      $v0, ($s2)
79001248: beqz    $v0, 0x79001260
7900124c: move    $v1, $s2
79001250: addiu   $v1, $v1, 4
79001254: lw      $a2, ($v1)
79001258: bnez    $a2, 0x79001250
7900125c: addiu   $s1, $s1, 1
79001260: lui     $v1, 0x7900
79001264: addiu   $s0, $v1, 0x1dd0   ; "libc_fs.so"
79001268: move    $a0, $s0
7900126c: jal     0x790016f8
79001270: addiu   $a1, $zero, 2
79001274: beql    $v0, $zero, 0x790012a8
79001278: move    $a0, $s0
7900127c: move    $a0, $s1
79001280: jal     0x79000818
79001284: move    $a1, $s2
79001288: jal     0x79001648
7900128c: move    $a0, $zero
79001290: lw      $ra, 0x1c($sp)
79001294: lw      $s2, 0x18($sp)
79001298: lw      $s1, 0x14($sp)
7900129c: lw      $s0, 0x10($sp)
790012a0: jr      $ra
790012a4: addiu   $sp, $sp, 0x20
790012a8: jal     0x790016f8
790012ac: addiu   $a1, $zero, 2
790012b0: bnel    $v0, $zero, 0x79001280
790012b4: move    $a0, $s1
790012b8: jal     0x79001758
790012bc: nop     
790012c0: lui     $a3, 0x7900
790012c4: move    $s0, $v0
790012c8: jal     0x790016b0
790012cc: addiu   $a0, $a3, 0x1ddc   ; "libc_fs.so open error"
790012d0: jal     0x79001728
790012d4: move    $a0, $s0
790012d8: b       0x79001280
790012dc: move    $a0, $s1
790012e0: jal     0x79001758
790012e4: nop     
790012e8: jal     0x790015a0
790012ec: move    $s0, $v0
790012f0: lui     $a0, 0x7900
790012f4: lui     $a1, 0x7900
790012f8: addiu   $a0, $a0, 0x1df4   ; "error! %s,%d:"
790012fc: addiu   $a1, $a1, 0x1874   ; "process_start"
79001300: move    $a3, $v0
79001304: jal     0x790016b0
79001308: addiu   $a2, $zero, 0x4d
7900130c: jal     0x79001728
79001310: move    $a0, $s0
79001314: b       0x79001290
79001318: move    $v0, $zero
7900131c: addiu   $sp, $sp, -0x50
79001320: sw      $ra, 0x4c($sp)
79001324: sw      $s2, 0x48($sp)
79001328: sw      $s1, 0x44($sp)
7900132c: sw      $s0, 0x40($sp)
79001330: move    $s1, $a0
79001334: move    $s2, $a2
79001338: move    $s0, $a1
7900133c: jal     0x79000000
79001340: sw      $zero, 0x38($sp)
79001344: jal     0x79001698
79001348: nop     
7900134c: jal     0x7900160c
79001350: addiu   $a0, $sp, 0x38
79001354: bnez    $v0, 0x790014ac
79001358: nop     
7900135c: jal     0x790015dc
79001360: nop     
79001364: lw      $a0, 0x38($sp)
79001368: jal     0x790015e8
7900136c: move    $a1, $v0
79001370: jal     0x790015dc
79001374: nop     
79001378: lw      $a0, 0x38($sp)
7900137c: move    $a1, $s1
79001380: move    $a2, $s0
79001384: jal     0x790015b8
79001388: move    $a3, $s2
7900138c: bnez    $v0, 0x79001428
79001390: move    $s1, $v0
79001394: jal     0x790015c4
79001398: lw      $a0, 0x38($sp)
7900139c: beqz    $v0, 0x790014e8
790013a0: addiu   $a0, $sp, 0x10
790013a4: lui     $t0, 0x7900
790013a8: addiu   $a3, $t0, 0x1208
790013ac: jal     0x79001618
790013b0: sw      $a3, 8($v0)
790013b4: addiu   $a0, $sp, 0x10
790013b8: jal     0x79001630
790013bc: addiu   $a1, $zero, 2
790013c0: move    $a1, $zero
790013c4: jal     0x7900163c
790013c8: addiu   $a0, $sp, 0x10
790013cc: jal     0x79001654
790013d0: lw      $a0, 0x38($sp)
790013d4: lui     $a2, 0x7900
790013d8: move    $s2, $v0
790013dc: addiu   $a2, $a2, 0x1210
790013e0: move    $a3, $zero
790013e4: addiu   $a1, $sp, 0x10
790013e8: jal     0x79001600
790013ec: addiu   $a0, $sp, 0x3c
790013f0: move    $a0, $s2
790013f4: jal     0x79001654
790013f8: move    $s1, $v0
790013fc: jal     0x79001624
79001400: addiu   $a0, $sp, 0x10
79001404: beqz    $s1, 0x79001488
79001408: nop     
7900140c: jal     0x790015dc
79001410: nop     
79001414: lw      $a0, 0x38($sp)
79001418: jal     0x790015f4
7900141c: move    $a1, $v0
79001420: jal     0x79001594
79001424: lw      $a0, 0x38($sp)
79001428: jal     0x790015d0
7900142c: nop     
79001430: jal     0x79001758
79001434: sw      $s1, ($v0)
79001438: jal     0x790015d0
7900143c: move    $s0, $v0
79001440: lw      $a3, ($v0)
79001444: lui     $t2, 0x7900
79001448: lui     $t1, 0x7900
7900144c: addiu   $a0, $t1, 0x1e20   ; "error! %s,%d:"
79001450: addiu   $a1, $t2, 0x1884   ; "__start"
79001454: jal     0x790016b0
79001458: addiu   $a2, $zero, 0xba
7900145c: jal     0x79001728
79001460: move    $a0, $s0
79001464: jal     0x790016a4
79001468: nop     
7900146c: lw      $ra, 0x4c($sp)
79001470: lw      $s2, 0x48($sp)
79001474: lw      $s1, 0x44($sp)
79001478: lw      $s0, 0x40($sp)
7900147c: addiu   $v0, $zero, -1
79001480: jr      $ra
79001484: addiu   $sp, $sp, 0x50
79001488: jal     0x790016a4
7900148c: nop     
79001490: lw      $ra, 0x4c($sp)
79001494: lw      $s2, 0x48($sp)
79001498: lw      $s1, 0x44($sp)
7900149c: lw      $s0, 0x40($sp)
790014a0: move    $v0, $zero
790014a4: jr      $ra
790014a8: addiu   $sp, $sp, 0x50
790014ac: jal     0x79001758
790014b0: nop     
790014b4: lui     $a1, 0x7900
790014b8: lui     $a0, 0x7900
790014bc: move    $s0, $v0
790014c0: addiu   $a1, $a1, 0x1884   ; "__start"
790014c4: addiu   $a2, $zero, 0x7c
790014c8: jal     0x790016b0
790014cc: addiu   $a0, $a0, 0x1e44   ; "error! %s,%d:"
790014d0: jal     0x79001728
790014d4: move    $a0, $s0
790014d8: jal     0x790016a4
790014dc: nop     
790014e0: b       0x79001470
790014e4: lw      $ra, 0x4c($sp)
790014e8: jal     0x79001758
790014ec: nop     
790014f0: move    $s0, $v0
790014f4: lui     $v1, 0x7900
790014f8: lw      $a3, 0x38($sp)
790014fc: lui     $v0, 0x7900
79001500: addiu   $a0, $v1, 0x1df4   ; "error! %s,%d:"
79001504: addiu   $a1, $v0, 0x1884   ; "__start"
79001508: jal     0x790016b0
7900150c: addiu   $a2, $zero, 0x95
79001510: jal     0x79001728
79001514: move    $a0, $s0
79001518: b       0x79001470
7900151c: lw      $ra, 0x4c($sp)
79001520: addiu   $sp, $sp, -0x20
79001524: sw      $ra, 0x1c($sp)
79001528: sw      $fp, 0x18($sp)
7900152c: move    $fp, $sp
79001530: lui     $v0, 0x7900
79001534: addiu   $v0, $v0, 0x2004
79001538: sw      $v0, 0x10($fp)
7900153c: lw      $v0, 0x10($fp)
79001540: lw      $v0, ($v0)
79001544: beqz    $v0, 0x79001570
79001548: nop     
7900154c: lw      $v0, 0x10($fp)
79001550: lw      $v0, ($v0)
79001554: jalr    $v0
79001558: nop     
7900155c: lw      $v0, 0x10($fp)
79001560: addiu   $v0, $v0, 4
79001564: sw      $v0, 0x10($fp)
79001568: b       0x7900153c
7900156c: nop     
79001570: move    $sp, $fp
79001574: lw      $ra, 0x1c($sp)
79001578: lw      $fp, 0x18($sp)
7900157c: addiu   $sp, $sp, 0x20
79001580: jr      $ra
79001584: nop     
79001588: lui     $v1, 7
7900158c: ori     $v1, $v1, 0x12
79001590: syscall 
79001594: lui     $v1, 7
79001598: ori     $v1, $v1, 5
7900159c: syscall 
790015a0: lui     $v1, 7
790015a4: ori     $v1, $v1, 0x16
790015a8: syscall 
790015ac: lui     $v1, 7
790015b0: ori     $v1, $v1, 0x1a
790015b4: syscall 
790015b8: lui     $v1, 7
790015bc: ori     $v1, $v1, 0x1d
790015c0: syscall 
790015c4: lui     $v1, 7
790015c8: ori     $v1, $v1, 6
790015cc: syscall 
790015d0: lui     $v1, 7
790015d4: ori     $v1, $v1, 0x24
790015d8: syscall 
790015dc: lui     $v1, 7
790015e0: ori     $v1, $v1, 0x25
790015e4: syscall 
790015e8: lui     $v1, 7
790015ec: ori     $v1, $v1, 0x27
790015f0: syscall 
790015f4: lui     $v1, 7
790015f8: ori     $v1, $v1, 0x28
790015fc: syscall 
79001600: lui     $v1, 7
79001604: ori     $v1, $v1, 0x60
79001608: syscall 
7900160c: lui     $v1, 7
79001610: ori     $v1, $v1, 4
79001614: syscall 
79001618: lui     $v1, 7
7900161c: ori     $v1, $v1, 0x70
79001620: syscall 
79001624: lui     $v1, 7
79001628: ori     $v1, $v1, 0x71
7900162c: syscall 
79001630: lui     $v1, 7
79001634: ori     $v1, $v1, 0x72
79001638: syscall 
7900163c: lui     $v1, 7
79001640: ori     $v1, $v1, 0x74
79001644: syscall 
79001648: lui     $v1, 7
7900164c: ori     $v1, $v1, 0x82
79001650: syscall 
79001654: lui     $v1, 7
79001658: ori     $v1, $v1, 0xe
7900165c: syscall 
79001660: lui     $v1, 7
79001664: ori     $v1, $v1, 0x83
79001668: syscall 
7900166c: lui     $v1, 6
79001670: ori     $v1, $v1, 0xf
79001674: syscall 
79001678: lui     $v1, 6
7900167c: ori     $v1, $v1, 1
79001680: syscall 
79001684: lui     $v1, 6
79001688: ori     $v1, $v1, 0x3f
7900168c: syscall 
79001690: lui     $v1, 6
79001694: syscall 
79001698: lui     $v1, 1
7900169c: ori     $v1, $v1, 2
790016a0: syscall 
790016a4: lui     $v1, 1
790016a8: ori     $v1, $v1, 3
790016ac: syscall 
790016b0: lui     $v1, 1
790016b4: ori     $v1, $v1, 0x32
790016b8: syscall 
790016bc: lui     $v1, 1
790016c0: ori     $v1, $v1, 0x3a
790016c4: syscall 
790016c8: lui     $v1, 1
790016cc: ori     $v1, $v1, 0x3b
790016d0: syscall 
790016d4: lui     $v1, 1
790016d8: ori     $v1, $v1, 0x41
790016dc: syscall 
790016e0: lui     $v1, 1
790016e4: ori     $v1, $v1, 0x43
790016e8: syscall 
790016ec: lui     $v1, 1
790016f0: ori     $v1, $v1, 0x6a
790016f4: syscall 
790016f8: lui     $v1, 1
790016fc: ori     $v1, $v1, 0x6c
79001700: syscall 
79001704: lui     $v1, 1
79001708: ori     $v1, $v1, 0x6d
7900170c: syscall 
79001710: lui     $v1, 1
79001714: ori     $v1, $v1, 0x6e
79001718: syscall 
7900171c: lui     $v1, 1
79001720: ori     $v1, $v1, 0x71
79001724: syscall 
79001728: lui     $v1, 2
7900172c: ori     $v1, $v1, 1
79001730: syscall 
79001734: lui     $v1, 2
79001738: ori     $v1, $v1, 2
7900173c: syscall 
79001740: lui     $v1, 2
79001744: ori     $v1, $v1, 3
79001748: syscall 
7900174c: lui     $v1, 2
79001750: ori     $v1, $v1, 0x3e
79001754: syscall 
79001758: lui     $v1, 2
7900175c: syscall 
79001760: lui     $v1, 2
79001764: ori     $v1, $v1, 0x55
79001768: syscall 
7900176c: lui     $v1, 2
79001770: ori     $v1, $v1, 0x62
79001774: syscall 
79001778: lui     $v1, 0x11
7900177c: ori     $v1, $v1, 1
79001780: syscall 
79001784: nop     
79001788: lui     $v1, 0x11
7900178c: ori     $v1, $v1, 3
79001790: syscall 
79001794: nop     
79001798: lui     $v1, 0x11
7900179c: ori     $v1, $v1, 4
790017a0: syscall 
790017a4: nop     
790017a8: lui     $v1, 0x11
790017ac: ori     $v1, $v1, 5
790017b0: syscall 
790017b4: nop     
790017b8: lui     $v1, 0x11
790017bc: syscall 
790017c0: nop     
790017c4: lui     $v1, 0x11
790017c8: ori     $v1, $v1, 6