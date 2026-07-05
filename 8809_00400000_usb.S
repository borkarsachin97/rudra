; Block 0: Marker 0x55, Addr 0x01c000a0, Size 0x0018 (24 bytes)
0x01c000a0:    nop
0x01c000a4:    lb	$zero, 0x280($t6)
0x01c000a8:    nop
0x01c000ac:    nop
0x01c000b0:    nop
0x01c000b4:    nop
; Block 1: Marker 0x56, Addr 0x01c0027c, Size 0x5834 (22580 bytes)
0x01c0027c:    nop
0x01c00280:    lui	$a1, 0x81c0
0x01c00284:    lw	$v1, 0xcc($a1)
0x01c00288:    addiu	$sp, $sp, -0x28
0x01c0028c:    andi	$v0, $v1, 0x40
0x01c00290:    sw	$s0, 0x1c($sp)
0x01c00294:    sw	$ra, 0x24($sp)
0x01c00298:    sw	$s1, 0x20($sp)
0x01c0029c:    beqz	$v0, 0x1c002e0
0x01c002a0:    move	$s0, $a0
0x01c002a4:    lui	$a2, 0x81c0
0x01c002a8:    lw	$v0, 0x278($a2)
0x01c002ac:    nop
0x01c002b0:    andi	$a0, $v0, 3
0x01c002b4:    bnez	$a0, 0x1c002e0
0x01c002b8:    lui	$t1, 0x7e40
0x01c002bc:    addu	$t0, $v0, $t1
0x01c002c0:    lui	$v1, 1
0x01c002c4:    sltu	$a3, $t0, $v1
0x01c002c8:    bnez	$a3, 0x1c002e4
0x01c002cc:    addiu	$s1, $zero, 1
0x01c002d0:    lui	$t2, 0x5e40
0x01c002d4:    addu	$s1, $v0, $t2
0x01c002d8:    j	0x1c002e4
0x01c002dc:    sltu	$s1, $s1, $v1
0x01c002e0:    move	$s1, $zero
0x01c002e4:    lui	$t9, 0x81c0
0x01c002e8:    lw	$v0, 0x274($t9)
0x01c002ec:    nop
0x01c002f0:    andi	$t8, $v0, 3
0x01c002f4:    bnez	$t8, 0x1c003c4
0x01c002f8:    lui	$v1, 0x7e40
0x01c002fc:    addu	$a1, $v0, $v1
0x01c00300:    lui	$v1, 1
0x01c00304:    sltu	$ra, $a1, $v1
0x01c00308:    bnez	$ra, 0x1c00324
0x01c0030c:    lui	$t2, 0xb007
0x01c00310:    lui	$a3, 0x5e40
0x01c00314:    addu	$a0, $v0, $a3
0x01c00318:    sltu	$a2, $a0, $v1
0x01c0031c:    beqz	$a2, 0x1c003c4
0x01c00320:    nop
0x01c00324:    lw	$t1, ($v0)
0x01c00328:    ori	$t0, $t2, 0x5ec6
0x01c0032c:    bne	$t1, $t0, 0x1c003c4
0x01c00330:    lui	$ra, 0x4ff8
0x01c00334:    lw	$t9, 4($v0)
0x01c00338:    ori	$t8, $ra, 0xa139
0x01c0033c:    bne	$t9, $t8, 0x1c003c4
0x01c00340:    addiu	$t1, $zero, 0xc
0x01c00344:    sw	$zero, ($v0)
0x01c00348:    lui	$v0, 0x81c0
0x01c0034c:    lw	$a1, 0x274($v0)
0x01c00350:    move	$t2, $v0
0x01c00354:    sw	$zero, 4($a1)
0x01c00358:    move	$v0, $zero
0x01c0035c:    lui	$a3, 0x8000
0x01c00360:    addiu	$t0, $zero, 3
0x01c00364:    lw	$t9, 0x274($t2)
0x01c00368:    move	$a2, $zero
0x01c0036c:    mtlo	$t9
0x01c00370:    madd	$v0, $t1
0x01c00374:    mflo	$v1
0x01c00378:    lw	$t8, 0xc($v1)
0x01c0037c:    lw	$a0, 8($v1)
0x01c00380:    or	$a1, $t8, $a3
0x01c00384:    lw	$v1, 0x10($v1)
0x01c00388:    j	0x1c003a4
0x01c0038c:    or	$a0, $a0, $a3
0x01c00390:    lw	$ra, ($a0)
0x01c00394:    nop
0x01c00398:    sw	$ra, ($a1)
0x01c0039c:    addiu	$a0, $a0, 4
0x01c003a0:    addiu	$a1, $a1, 4
0x01c003a4:    sltu	$t8, $a2, $v1
0x01c003a8:    bnez	$t8, 0x1c00390
0x01c003ac:    addiu	$a2, $a2, 1
0x01c003b0:    addiu	$v0, $v0, 1
0x01c003b4:    bne	$v0, $t0, 0x1c00364
0x01c003b8:    nop
0x01c003bc:    jal	0x1e002c0
0x01c003c0:    nop
0x01c003c4:    beqz	$s1, 0x1c00420
0x01c003c8:    lui	$v0, 0x81c0
0x01c003cc:    lw	$t1, 0x278($v0)
0x01c003d0:    lui	$t0, 0xb007
0x01c003d4:    lw	$a3, 4($t1)
0x01c003d8:    ori	$a2, $t0, 0x5ec7
0x01c003dc:    bne	$a3, $a2, 0x1c00420
0x01c003e0:    addiu	$a0, $zero, 0x55
0x01c003e4:    jalx	0x1e01030
0x01c003e8:    sw	$v0, 0x10($sp)
0x01c003ec:    lw	$t1, 0x10($sp)
0x01c003f0:    addiu	$t0, $zero, -0xe01
0x01c003f4:    lw	$t8, 0x278($t1)
0x01c003f8:    lui	$v0, 0xa1a0
0x01c003fc:    lw	$a3, 8($t8)
0x01c00400:    ori	$t2, $v0, 0x4000
0x01c00404:    and	$a2, $a3, $t0
0x01c00408:    sw	$a2, 0x40c($t2)
0x01c0040c:    lw	$a0, 0xc($t8)
0x01c00410:    lui	$t9, 0xffcf
0x01c00414:    ori	$v1, $t9, 0xffff
0x01c00418:    and	$a1, $a0, $v1
0x01c0041c:    sw	$a1, 0x418($t2)
0x01c00420:    jalx	0x1c00688
0x01c00424:    nop
0x01c00428:    beqz	$s1, 0x1c00474
0x01c0042c:    lui	$ra, 0xa1a3
0x01c00430:    lui	$a0, 0x81c0
0x01c00434:    lw	$v1, 0x278($a0)
0x01c00438:    lui	$a1, 0x4e6a
0x01c0043c:    lw	$t2, ($v1)
0x01c00440:    ori	$ra, $a1, 0x821c
0x01c00444:    bne	$t2, $ra, 0x1c00470
0x01c00448:    sw	$zero, ($v1)
0x01c0044c:    lui	$a2, 0xa1a3
0x01c00450:    addiu	$t8, $zero, 0xaa
0x01c00454:    ori	$t9, $a2, 0xf000
0x01c00458:    addiu	$a0, $zero, 0x56
0x01c0045c:    sw	$t8, 0x14($t9)
0x01c00460:    jalx	0x1e01030
0x01c00464:    nop
0x01c00468:    jalx	0x1c0068c
0x01c0046c:    nop
0x01c00470:    lui	$ra, 0xa1a3
0x01c00474:    ori	$t1, $ra, 0xf000
0x01c00478:    lui	$v0, 0
0x01c0047c:    lui	$t0, 0x81c0
0x01c00480:    lui	$a3, 0
0x01c00484:    sw	$zero, 0x14($t1)
0x01c00488:    addiu	$v0, $v0, 0
0x01c0048c:    addiu	$v1, $t0, 0x280
0x01c00490:    j	0x1c004a8
0x01c00494:    addiu	$a0, $a3, 0
0x01c00498:    lw	$t2, ($v0)
0x01c0049c:    addiu	$v0, $v0, 4
0x01c004a0:    sw	$t2, ($v1)
0x01c004a4:    addiu	$v1, $v1, 4
0x01c004a8:    sltu	$a1, $v0, $a0
0x01c004ac:    bnez	$a1, 0x1c00498
0x01c004b0:    nop
0x01c004b4:    beqz	$s1, 0x1c0053c
0x01c004b8:    lui	$a0, 0x4a6
0x01c004bc:    lui	$t9, 0x81c0
0x01c004c0:    lw	$v0, 0x278($t9)
0x01c004c4:    lui	$v1, 0xb007
0x01c004c8:    lw	$a0, 4($v0)
0x01c004cc:    ori	$s1, $v1, 0x5ec7
0x01c004d0:    bne	$a0, $s1, 0x1c00538
0x01c004d4:    lui	$a3, 0xebc0
0x01c004d8:    lw	$a2, 0x10($v0)
0x01c004dc:    ori	$t8, $a3, 0xe28
0x01c004e0:    bne	$a2, $t8, 0x1c0053c
0x01c004e4:    lui	$a0, 0x4a6
0x01c004e8:    lw	$a0, 0x14($v0)
0x01c004ec:    lui	$v0, 0x632
0x01c004f0:    ori	$t0, $v0, 0xea00
0x01c004f4:    beq	$a0, $t0, 0x1c00540
0x01c004f8:    ori	$t1, $v0, 0xea01
0x01c004fc:    sltu	$v0, $a0, $t1
0x01c00500:    beqz	$v0, 0x1c0051c
0x01c00504:    lui	$t2, 0x319
0x01c00508:    ori	$ra, $t2, 0x7500
0x01c0050c:    beq	$a0, $ra, 0x1c00540
0x01c00510:    lui	$a1, 0x4a6
0x01c00514:    j	0x1c00530
0x01c00518:    ori	$v0, $a1, 0x2f80
0x01c0051c:    lui	$v1, 0x770
0x01c00520:    ori	$s1, $v1, 0x4c00
0x01c00524:    beq	$a0, $s1, 0x1c00540
0x01c00528:    lui	$t9, 0x843
0x01c0052c:    ori	$v0, $t9, 0xe2ab
0x01c00530:    beq	$a0, $v0, 0x1c00540
0x01c00534:    nop
0x01c00538:    lui	$a0, 0x4a6
0x01c0053c:    ori	$a0, $a0, 0x2f80
0x01c00540:    jalx	0x1c00a90
0x01c00544:    sw	$a0, 0x10($sp)
0x01c00548:    lw	$a0, 0x10($sp)
0x01c0054c:    jalx	0x1c007ec
0x01c00550:    lui	$s1, 0x6666
0x01c00554:    jalx	0x1e01030
0x01c00558:    ori	$a0, $s1, 0x6666
0x01c0055c:    lui	$a1, 0xa18c
0x01c00560:    ori	$t0, $a1, 4
0x01c00564:    addiu	$t2, $zero, 1
0x01c00568:    sw	$t2, ($t0)
0x01c0056c:    lui	$t1, 0xa208
0x01c00570:    lhu	$v0, ($t1)
0x01c00574:    lw	$a0, ($t0)
0x01c00578:    andi	$a3, $v0, 0xffff
0x01c0057c:    sw	$zero, ($t0)
0x01c00580:    move	$a0, $a3
0x01c00584:    jalx	0x1e01030
0x01c00588:    sw	$a3, 0x10($sp)
0x01c0058c:    lw	$a2, 0x10($sp)
0x01c00590:    addiu	$t8, $zero, 0xd
0x01c00594:    andi	$v0, $a2, 0x1f
0x01c00598:    beq	$v0, $t8, 0x1c005d0
0x01c0059c:    addiu	$ra, $zero, 9
0x01c005a0:    beq	$v0, $ra, 0x1c005d4
0x01c005a4:    addiu	$a0, $zero, 2
0x01c005a8:    addiu	$v1, $zero, 6
0x01c005ac:    beq	$v0, $v1, 0x1c005d4
0x01c005b0:    addiu	$a0, $zero, 3
0x01c005b4:    addiu	$t9, $zero, 0xa
0x01c005b8:    bne	$v0, $t9, 0x1c005d0
0x01c005bc:    nop
0x01c005c0:    jalx	0x1e01030
0x01c005c4:    ori	$a0, $s1, 0x7777
0x01c005c8:    j	0x1c005d4
0x01c005cc:    addiu	$a0, $zero, 4
0x01c005d0:    addiu	$a0, $zero, 1
0x01c005d4:    jalx	0x1c007d4
0x01c005d8:    lui	$s1, 0
0x01c005dc:    lui	$a2, 0x4a6
0x01c005e0:    jalx	0x1c007ec
0x01c005e4:    ori	$a0, $a2, 0x2f80
0x01c005e8:    jalx	0x1c006e8
0x01c005ec:    nop
0x01c005f0:    jalx	0x1c00b28
0x01c005f4:    move	$a0, $v0
0x01c005f8:    lui	$a0, 0x8200
0x01c005fc:    lui	$t8, 0
0x01c00600:    addiu	$v1, $a0, 0
0x01c00604:    addiu	$v0, $t8, 0
0x01c00608:    j	0x1c00620
0x01c0060c:    addiu	$a0, $s1, 0
0x01c00610:    lw	$a3, ($v0)
0x01c00614:    addiu	$v0, $v0, 4
0x01c00618:    sw	$a3, ($v1)
0x01c0061c:    addiu	$v1, $v1, 4
0x01c00620:    sltu	$t0, $v0, $a0
0x01c00624:    bnez	$t0, 0x1c00610
0x01c00628:    lui	$t1, 0x8200
0x01c0062c:    lui	$v0, 0x8200
0x01c00630:    addiu	$v0, $v0, 0
0x01c00634:    j	0x1c00644
0x01c00638:    addiu	$v1, $t1, 0
0x01c0063c:    sw	$zero, ($v0)
0x01c00640:    addiu	$v0, $v0, 4
0x01c00644:    sltu	$t2, $v0, $v1
0x01c00648:    bnez	$t2, 0x1c0063c
0x01c0064c:    addiu	$ra, $zero, 0x210
0x01c00650:    lui	$v1, 0xa1a2
0x01c00654:    ori	$a1, $v1, 0x5014
0x01c00658:    sw	$ra, ($a1)
0x01c0065c:    jalx	0x1c006a8
0x01c00660:    nop
0x01c00664:    jalx	0x1c031e4
0x01c00668:    move	$a0, $v0
0x01c0066c:    jal	0x1c00b50
0x01c00670:    move	$a0, $s0
0x01c00674:    lw	$ra, 0x24($sp)
0x01c00678:    lw	$s1, 0x20($sp)
0x01c0067c:    lw	$s0, 0x1c($sp)
0x01c00680:    jr	$ra
0x01c00684:    addiu	$sp, $sp, 0x28
0x01c00688:    .word	0x6500e820 ; unknown opcode/data
0x01c0068c:    lwr	$zero, -0x4cfa($k0)
0x01c00690:    .word	0x63fd6c02 ; unknown opcode/data
0x01c00694:    .word	0x6205ea8d ; unknown opcode/data
0x01c00698:    .word	0x01901b03 ; unknown opcode/data
0x01c0069c:    lhu	$a1, -0x24c0($t8)
0x01c006a0:    .word	0x6303ef00 ; unknown opcode/data
0x01c006a4:    lb	$zero, 0xcc($t6)
0x01c006a8:    swc2	$0, -0x4dfe($at)
0x01c006ac:    .word	0x65006500 ; unknown opcode/data
0x01c006b0:    lb	$zero, 0x704($t6)
0x01c006b4:    swc2	$12, 0x6aff($s4)
0x01c006b8:    .word	0xb6076b00 ; unknown opcode/data
0x01c006bc:    sh	$zero, -0x1c2b($t4)
0x01c006c0:    sltiu	$v1, $zero, -0x13b2
0x01c006c4:    swc2	$0, 0x6aff($at)
0x01c006c8:    .word	0x4b01ea6c ; unknown opcode/data
0x01c006cc:    .word	0x61f57340 ; unknown opcode/data
0x01c006d0:    .word	0x6affe820 ; unknown opcode/data
0x01c006d4:    lb	$zero, 0x734($t6)
0x01c006d8:    .word	0x6a02b303 ; unknown opcode/data
0x01c006dc:    swc2	$0, -0x23a0($at)
0x01c006e0:    .word	0x6500dd40 ; unknown opcode/data
0x01c006e4:    lb	$zero, 0x774($t6)
0x01c006e8:    .word	0x620563fd ; unknown opcode/data
0x01c006ec:    .word	0x01f81a03 ; unknown opcode/data
0x01c006f0:    lhu	$a1, 0x6500($t8)
0x01c006f4:    .word	0xb303324c ; unknown opcode/data
0x01c006f8:    .word	0xef00e349 ; unknown opcode/data
0x01c006fc:    .word	0x65006303 ; unknown opcode/data
0x01c00700:    lb	$zero, 0x70c($t6)
0x01c00704:    beq	$zero, $t2, 0x1c08f20
0x01c00708:    .word	0x00010011 ; unknown opcode/data
0x01c0070c:    beq	$zero, $t7, 0x1c01744
0x01c00710:    dlsa	$a0, $at, $s0, 1
0x01c00714:    beq	$zero, $t7, 0x1c0174c
0x01c00718:    dlsa	$a0, $at, $s0, 1
0x01c0071c:    beq	$zero, $t7, 0x1c00754
0x01c00720:    dlsa	$a0, $at, $s0, 1
0x01c00724:    beq	$zero, $t6, 0x1c0075c
0x01c00728:    dlsa	$zero, $at, $s0, 1
0x01c0072c:    beq	$zero, $t6, 0x1c00764
0x01c00730:    dlsa	$a0, $at, $s0, 1
0x01c00734:    andi	$s4, $t1, 0x372a
0x01c00738:    addi	$zero, $at, 0x205e
0x01c0073c:    andi	$s5, $s1, 0x3830
0x01c00740:    addi	$zero, $at, 0x2056
0x01c00744:    andi	$s6, $t9, 0x3923
0x01c00748:    addi	$zero, $at, 0x203e
0x01c0074c:    .word	0x4d435d59 ; unknown opcode/data
0x01c00750:    addi	$zero, $at, 0x203c
0x01c00754:    addi	$zero, $at, 0x5b5c
0x01c00758:    addi	$zero, $at, 0x2044
0x01c0075c:    addi	$zero, $at, 0x2020
0x01c00760:    addi	$zero, $at, 0x2020
0x01c00764:    addi	$zero, $at, 0x2020
0x01c00768:    addi	$zero, $at, 0x2020
0x01c0076c:    addi	$zero, $at, 0x2020
0x01c00770:    addi	$zero, $at, 0x2020
0x01c00774:    tge	$zero, $zero, 0x134
0x01c00778:    .word	0xb607b306 ; unknown opcode/data
0x01c0077c:    .word	0xddc0b507 ; unknown opcode/data
0x01c00780:    lwr	$zero, -0xf60($k0)
0x01c00784:    swc2	$13, -0x4bfa($s4)
0x01c00788:    ldc2	$0, -0xf60($k0)
0x01c0078c:    .word	0x6500e820 ; unknown opcode/data
0x01c00790:    sb	$zero, ($t5)
0x01c00794:    lb	$zero, 0x220($t6)
0x01c00798:    lb	$zero, 0x278($t6)
0x01c0079c:    .word	0x00400000 ; unknown opcode/data
0x01c007a0:    .word	0x63fdb306 ; unknown opcode/data
0x01c007a4:    .word	0x6205b206 ; unknown opcode/data
0x01c007a8:    ldc2	$3, -0x257e($s5)
0x01c007ac:    .word	0x01de1a03 ; unknown opcode/data
0x01c007b0:    lhu	$a1, -0x259f($t8)
0x01c007b4:    .word	0x6303ef00 ; unknown opcode/data
0x01c007b8:    .word	0xb0075ec7 ; unknown opcode/data
0x01c007bc:    lb	$zero, 0x220($t6)
0x01c007c0:    .word	0xb204b303 ; unknown opcode/data
0x01c007c4:    swc2	$0, -0x257b($at)
0x01c007c8:    .word	0x6500da64 ; unknown opcode/data
0x01c007cc:    swc2	$0, 0xe28($fp)
0x01c007d0:    lb	$zero, 0x220($t6)
0x01c007d4:    swc2	$0, -0x4dfe($at)
0x01c007d8:    .word	0x6500c298 ; unknown opcode/data
0x01c007dc:    lb	$zero, 0x220($t6)
0x01c007e0:    swc2	$0, -0x4dfe($at)
0x01c007e4:    .word	0x6500a258 ; unknown opcode/data
0x01c007e8:    lb	$zero, 0x220($t6)
0x01c007ec:    .word	0x63fdb233 ; unknown opcode/data
0x01c007f0:    .word	0x6205b333 ; unknown opcode/data
0x01c007f4:    lwr	$zero, -0x13b6($k1)
0x01c007f8:    .word	0x6d46610c ; unknown opcode/data
0x01c007fc:    .word	0xb732b631 ; unknown opcode/data
0x01c00800:    .word	0xdeb4dee0 ; unknown opcode/data
0x01c00804:    .word	0x1a03b531 ; unknown opcode/data
0x01c00808:    .word	0xdea001f0 ; unknown opcode/data
0x01c0080c:    .word	0xef009705 ; unknown opcode/data
0x01c00810:    swc2	$3, 0x6303($s4)
0x01c00814:    .word	0xb22e6010 ; unknown opcode/data
0x01c00818:    .word	0x601aec4a ; unknown opcode/data
0x01c0081c:    .word	0x6138ea83 ; unknown opcode/data
0x01c00820:    swc2	$14, -0x4dd4($s4)
0x01c00824:    .word	0xb52c2226 ; unknown opcode/data
0x01c00828:    addiu	$at, $t2, -0x1272
0x01c0082c:    .word	0xee8eb62b ; unknown opcode/data
0x01c00830:    .word	0x6d472e13 ; unknown opcode/data
0x01c00834:    .word	0xb22a17e3 ; unknown opcode/data
0x01c00838:    .word	0x600cec4a ; unknown opcode/data
0x01c0083c:    .word	0x611bea83 ; unknown opcode/data
0x01c00840:    swc2	$14, -0x4dd8($s4)
0x01c00844:    .word	0xb528220a ; unknown opcode/data
0x01c00848:    sltiu	$a2, $t0, -0x1272
0x01c0084c:    bne	$fp, $s6, 0x1c1bd54
0x01c00850:    bne	$fp, $s4, 0x1c1bd7c
0x01c00854:    bne	$fp, $s2, 0x1c1bd60
0x01c00858:    .word	0xb61ae845 ; unknown opcode/data
0x01c0085c:    .word	0x6d40b71a ; unknown opcode/data
0x01c00860:    .word	0xdeb4dee0 ; unknown opcode/data
0x01c00864:    .word	0x1a03b519 ; unknown opcode/data
0x01c00868:    .word	0xdea001f0 ; unknown opcode/data
0x01c0086c:    .word	0xef009705 ; unknown opcode/data
0x01c00870:    .word	0x6d486303 ; unknown opcode/data
0x01c00874:    .word	0xb61d17c3 ; unknown opcode/data
0x01c00878:    addiu	$t0, $s0, -0x1172
0x01c0087c:    .word	0xef8eb71c ; unknown opcode/data
0x01c00880:    .word	0xb31c2714 ; unknown opcode/data
0x01c00884:    slti	$t0, $ra, -0x1472
0x01c00888:    bne	$sp, $t8, 0x1c1bd98
0x01c0088c:    bne	$sp, $s6, 0x1c1bda0
0x01c00890:    .word	0xef8eb719 ; unknown opcode/data
0x01c00894:    .word	0xb3192708 ; unknown opcode/data
0x01c00898:    addi	$t3, $t8, -0x1472
0x01c0089c:    swc2	$14, -0x4de8($s4)
0x01c008a0:    .word	0x6d4b2adb ; unknown opcode/data
0x01c008a4:    .word	0x6d4c17ab ; unknown opcode/data
0x01c008a8:    .word	0x6d4517a9 ; unknown opcode/data
0x01c008ac:    .word	0x6d4917a7 ; unknown opcode/data
0x01c008b0:    .word	0x6d4d17a5 ; unknown opcode/data
0x01c008b4:    .word	0x650017a3 ; unknown opcode/data
0x01c008b8:    bgezl	$s6, 0x1c0c000
0x01c008bc:    sb	$t4, ($t4)
0x01c008c0:    sb	$zero, ($t5)
0x01c008c4:    movt	$zero, $a1, $fcc1
0x01c008c8:    .word	0x00a50000 ; unknown opcode/data
0x01c008cc:    j	0xa81b248
0x01c008d0:    j	0x10f8aac
0x01c008d4:    j	0x5317c00
0x01c008d8:    bltzal	$k1, 0x1c138dc
0x01c008dc:    .word	0x03197500 ; unknown opcode/data
0x01c008e0:    .word	0x018cba80 ; unknown opcode/data
0x01c008e4:    .word	0x025317c0 ; unknown opcode/data
0x01c008e8:    bltzal	$t2, 0x1c0e210
0x01c008ec:    bltzall	$s1, 0x1bfb0f0
0x01c008f0:    .word	0x04a62f80 ; unknown opcode/data
0x01c008f4:    jal	0xb826000
0x01c008f8:    beq	$s4, $t8, 0x1bf00fc
0x01c008fc:    jal	0x1975000
0x01c00900:    .word	0xd00563fc ; unknown opcode/data
0x01c00904:    .word	0xd1066207 ; unknown opcode/data
0x01c00908:    lwr	$zero, -0x4fd5($v1)
0x01c0090c:    .word	0xb22b9b20 ; unknown opcode/data
0x01c00910:    lwr	$zero, 0x5c05($s2)
0x01c00914:    .word	0x9de09dc1 ; unknown opcode/data
0x01c00918:    .word	0x6a006107 ; unknown opcode/data
0x01c0091c:    lhu	$a3, -0x24e0($t8)
0x01c00920:    lbu	$a1, -0x6efa($zero)
0x01c00924:    .word	0x6304ef00 ; unknown opcode/data
0x01c00928:    j	0x810d210
0x01c0092c:    lw	$zero, -0x1d6b($t4)
0x01c00930:    .word	0xed00e295 ; unknown opcode/data
0x01c00934:    .word	0x65006500 ; unknown opcode/data
0x01c00938:    .word	0x003f003b ; unknown opcode/data
0x01c0093c:    .word	0x000b0063 ; unknown opcode/data
0x01c00940:    .word	0xb51f0023 ; unknown opcode/data
0x01c00944:    sdc1	$f0, -0x4de1($zero)
0x01c00948:    sdc1	$f0, -0x2214($at)
0x01c0094c:    ldc2	$0, -0x2238($t9)
0x01c00950:    lbu	$a2, -0x68f9($t0)
0x01c00954:    .word	0xef009005 ; unknown opcode/data
0x01c00958:    .word	0xb4196304 ; unknown opcode/data
0x01c0095c:    sdc1	$f0, -0x4de6($zero)
0x01c00960:    sdc1	$f0, -0x2314($at)
0x01c00964:    ldc2	$0, -0x2330($t9)
0x01c00968:    lbu	$a2, -0x68f9($t0)
0x01c0096c:    .word	0xef009005 ; unknown opcode/data
0x01c00970:    swc2	$5, 0x6304($v0)
0x01c00974:    .word	0xb31217d2 ; unknown opcode/data
0x01c00978:    sdc1	$f0, 0x6787($zero)
0x01c0097c:    .word	0x67a6dbec ; unknown opcode/data
0x01c00980:    ldc2	$24, -0xc00($fp)
0x01c00984:    .word	0x01e81a03 ; unknown opcode/data
0x01c00988:    lwr	$zero, 0x6500($v1)
0x01c0098c:    ldc2	$0, -0x4df1($t9)
0x01c00990:    lbu	$a2, -0x68f9($t0)
0x01c00994:    .word	0xef009005 ; unknown opcode/data
0x01c00998:    .word	0xb0096304 ; unknown opcode/data
0x01c0099c:    sdc1	$f0, -0x4df4($zero)
0x01c009a0:    sdc1	$f0, -0x2714($at)
0x01c009a4:    ldc2	$0, -0x2740($t9)
0x01c009a8:    lbu	$a2, -0x68f9($t0)
0x01c009ac:    .word	0xef009005 ; unknown opcode/data
0x01c009b0:    .word	0x65006304 ; unknown opcode/data
0x01c009b4:    lb	$zero, 0x5574($t6)
0x01c009b8:    sb	$t4, ($t4)
0x01c009bc:    sb	$zero, 0x4000($t5)
0x01c009c0:    sb	$t0, ($t4)
0x01c009c4:    sb	$zero, ($t0)
0x01c009c8:    sb	$zero, ($s0)
0x01c009cc:    sb	$zero, ($t4)
0x01c009d0:    .word	0xd10663fc ; unknown opcode/data
0x01c009d4:    .word	0xd0056207 ; unknown opcode/data
0x01c009d8:    lwr	$zero, -0x4ef8($t2)
0x01c009dc:    lwr	$zero, 0x67c5($s0)
0x01c009e0:    .word	0x1a0367a4 ; unknown opcode/data
0x01c009e4:    .word	0x6c01039b ; unknown opcode/data
0x01c009e8:    .word	0xb2059960 ; unknown opcode/data
0x01c009ec:    lhu	$a3, -0x2500($t8)
0x01c009f0:    lbu	$a1, -0x6efa($zero)
0x01c009f4:    .word	0x6304ef00 ; unknown opcode/data
0x01c009f8:    lb	$zero, 0x5574($t6)
0x01c009fc:    sb	$zero, ($s0)
0x01c00a00:    .word	0xd10663fc ; unknown opcode/data
0x01c00a04:    .word	0xd0056207 ; unknown opcode/data
0x01c00a08:    lwr	$zero, -0x4ef8($t4)
0x01c00a0c:    .word	0xb2089c00 ; unknown opcode/data
0x01c00a10:    .word	0x1a036c00 ; unknown opcode/data
0x01c00a14:    lwr	$zero, 0x39b($s2)
0x01c00a18:    .word	0xb2069960 ; unknown opcode/data
0x01c00a1c:    lhu	$a3, -0x2500($t8)
0x01c00a20:    lbu	$a1, -0x6efa($zero)
0x01c00a24:    .word	0x6304ef00 ; unknown opcode/data
0x01c00a28:    lb	$zero, 0x5574($t6)
0x01c00a2c:    sb	$t4, ($t4)
0x01c00a30:    swl	$zero, ($zero)
0x01c00a34:    .word	0x620963fb ; unknown opcode/data
0x01c00a38:    .word	0xd007d108 ; unknown opcode/data
0x01c00a3c:    lwr	$zero, -0x4ced($k0)
0x01c00a40:    lwr	$zero, -0x2bf6($s1)
0x01c00a44:    .word	0x03c21a03 ; unknown opcode/data
0x01c00a48:    .word	0x67626800 ; unknown opcode/data
0x01c00a4c:    .word	0x1a031008 ; unknown opcode/data
0x01c00a50:    .word	0xd30403c2 ; unknown opcode/data
0x01c00a54:    sc	$s3, -0x6cfc($s3)
0x01c00a58:    .word	0x61015c05 ; unknown opcode/data
0x01c00a5c:    .word	0xb40c6801 ; unknown opcode/data
0x01c00a60:    .word	0x9cc26d01 ; unknown opcode/data
0x01c00a64:    sltiu	$v1, $s0, -0x1154
0x01c00a68:    .word	0x674520f2 ; unknown opcode/data
0x01c00a6c:    .word	0x67501004 ; unknown opcode/data
0x01c00a70:    lhu	$t2, 0x2802($t0)
0x01c00a74:    .word	0xb005dca2 ; unknown opcode/data
0x01c00a78:    .word	0xdf2098e0 ; unknown opcode/data
0x01c00a7c:    lbu	$t0, -0x68f7($t0)
0x01c00a80:    .word	0xef009007 ; unknown opcode/data
0x01c00a84:    .word	0x65006305 ; unknown opcode/data
0x01c00a88:    lb	$zero, 0x5574($t6)
0x01c00a8c:    sb	$v1, -0x1000($t5)
0x01c00a90:    .word	0xb50db20c ; unknown opcode/data
0x01c00a94:    .word	0x6f01b30d ; unknown opcode/data
0x01c00a98:    .word	0x6c00b60d ; unknown opcode/data
0x01c00a9c:    ldc2	$0, -0x3920($s5)
0x01c00aa0:    ldc2	$17, -0x256f($s3)
0x01c00aa4:    .word	0xb40bb207 ; unknown opcode/data
0x01c00aa8:    swc2	$12, -0x658e($gp)
0x01c00aac:    lwr	$s1, 0x23fb($s7)
0x01c00ab0:    .word	0xb60ab309 ; unknown opcode/data
0x01c00ab4:    .word	0xef6db50a ; unknown opcode/data
0x01c00ab8:    ldc2	$18, -0x250f($s6)
0x01c00abc:    ldc2	$0, -0x17e0($s5)
0x01c00ac0:    sb	$zero, ($t5)
0x01c00ac4:    movt	$zero, $a1, $fcc1
0x01c00ac8:    .word	0x00110011 ; unknown opcode/data
0x01c00acc:    lb	$zero, 0x5570($t6)
0x01c00ad0:    .word	0x01000000 ; unknown opcode/data
0x01c00ad4:    b	0x1c04ad8
0x01c00ad8:    .word	0x40000020 ; unknown opcode/data
0x01c00adc:    .word	0x00a50000 ; unknown opcode/data
0x01c00ae0:    lwr	$zero, -0x4df5($s2)
0x01c00ae4:    andi	$v0, $k0, 0x2c03
0x01c00ae8:    andi	$v0, $s3, 0xe820
0x01c00aec:    .word	0x61067401 ; unknown opcode/data
0x01c00af0:    .word	0x6d00f00e ; unknown opcode/data
0x01c00af4:    ori	$v0, $a1, 0xed4c
0x01c00af8:    andi	$s2, $s4, 0xe820
0x01c00afc:    .word	0x61037402 ; unknown opcode/data
0x01c00b00:    .word	0x6e1ff7e1 ; unknown opcode/data
0x01c00b04:    swc2	$0, -0x1534($at)
0x01c00b08:    .word	0x65006500 ; unknown opcode/data
0x01c00b0c:    sb	$v0, 0x4000($t5)
0x01c00b10:    lwr	$a1, -0x4dfb($s2)
0x01c00b14:    .word	0x9ea5b604 ; unknown opcode/data
0x01c00b18:    swc2	$3, -0x1ab1($gp)
0x01c00b1c:    swc2	$0, 0x61fb($at)
0x01c00b20:    .word	0x65006500 ; unknown opcode/data
0x01c00b24:    sb	$zero, 0x2000($t5)
0x01c00b28:    .word	0x620563fd ; unknown opcode/data
0x01c00b2c:    swc2	$5, 0x2c01($v0)
0x01c00b30:    .word	0x1a03b506 ; unknown opcode/data
0x01c00b34:    .word	0x65000274 ; unknown opcode/data
0x01c00b38:    .word	0xf008b205 ; unknown opcode/data
0x01c00b3c:    ldc2	$0, 0x6b00($s3)
0x01c00b40:    .word	0xef009705 ; unknown opcode/data
0x01c00b44:    .word	0x65006303 ; unknown opcode/data
0x01c00b48:    lb	$zero, 0xf15($t6)
0x01c00b4c:    sb	$zero, 0x4410($t5)
0x01c00b50:    lui	$a2, 0x81c1
0x01c00b54:    lui	$a1, 0x81c0
0x01c00b58:    addiu	$v1, $a2, -4
0x01c00b5c:    sw	$v1, 0xc4($a1)
0x01c00b60:    addiu	$sp, $sp, -0x18
0x01c00b64:    sw	$ra, 0x14($sp)
0x01c00b68:    lw	$v0, 0xc4($a1)
0x01c00b6c:    nop
0x01c00b70:    jal	0x1c00bc0
0x01c00b74:    move	$sp, $v0
0x01c00b78:    nop
0x01c00b7c:    lw	$ra, 0x14($sp)
0x01c00b80:    nop
0x01c00b84:    jr	$ra
0x01c00b88:    addiu	$sp, $sp, 0x18
0x01c00b8c:    addiu	$sp, $sp, -0x18
0x01c00b90:    sw	$ra, 0x14($sp)
0x01c00b94:    break	1
0x01c00b98:    nop
0x01c00b9c:    nop
0x01c00ba0:    nop
0x01c00ba4:    move	$a0, $zero
0x01c00ba8:    jal	0x1c011cc
0x01c00bac:    move	$a1, $zero
0x01c00bb0:    lw	$ra, 0x14($sp)
0x01c00bb4:    nop
0x01c00bb8:    jr	$ra
0x01c00bbc:    addiu	$sp, $sp, 0x18
0x01c00bc0:    addiu	$sp, $sp, -0x18
0x01c00bc4:    sw	$s0, 0x10($sp)
0x01c00bc8:    sw	$ra, 0x14($sp)
0x01c00bcc:    lui	$a1, 0xa1a0
0x01c00bd0:    lw	$v1, 0xa0($a1)
0x01c00bd4:    move	$s0, $a0
0x01c00bd8:    andi	$v0, $v1, 1
0x01c00bdc:    beqz	$v0, 0x1c00c54
0x01c00be0:    lui	$v1, 0xa1c0
0x01c00be4:    lui	$a3, 0xc001
0x01c00be8:    lw	$a0, 0x5a10($v1)
0x01c00bec:    ori	$a2, $a3, 0xc001
0x01c00bf0:    beq	$a0, $a2, 0x1c00c04
0x01c00bf4:    lui	$t0, 0xdead
0x01c00bf8:    ori	$v0, $t0, 0xbeef
0x01c00bfc:    bne	$a0, $v0, 0x1c00c5c
0x01c00c00:    nop
0x01c00c04:    lui	$v0, 0xa198
0x01c00c08:    lui	$t1, 0xa1c0
0x01c00c0c:    lui	$a0, 0x5e68
0x01c00c10:    addiu	$a1, $t1, 0x5a10
0x01c00c14:    ori	$a0, $a0, 4
0x01c00c18:    ori	$v1, $v0, 0x98
0x01c00c1c:    addu	$t9, $a1, $v0
0x01c00c20:    lw	$t8, ($v0)
0x01c00c24:    addu	$t2, $t9, $a0
0x01c00c28:    addiu	$v0, $v0, 4
0x01c00c2c:    bne	$v0, $v1, 0x1c00c1c
0x01c00c30:    sw	$t8, ($t2)
0x01c00c34:    lui	$v1, 0xc001
0x01c00c38:    ori	$v0, $v1, 0xc001
0x01c00c3c:    lui	$ra, 0xa1c0
0x01c00c40:    sw	$v0, 0x5a10($ra)
0x01c00c44:    jalx	0x1c02470
0x01c00c48:    nop
0x01c00c4c:    j	0x1c00c64
0x01c00c50:    lui	$a0, 0x81c0
0x01c00c54:    lui	$a1, 0xc001
0x01c00c58:    ori	$v0, $a1, 0xc001
0x01c00c5c:    sw	$v0, 0x5a10($v1)
0x01c00c60:    lui	$a0, 0x81c0
0x01c00c64:    lui	$t2, 0x81c0
0x01c00c68:    lui	$t1, 0x81c0
0x01c00c6c:    lui	$t0, 0x81b0
0x01c00c70:    lui	$a3, 0
0x01c00c74:    lui	$a2, 0
0x01c00c78:    sw	$zero, 0xb8($t2)
0x01c00c7c:    sw	$zero, 0xc0($t1)
0x01c00c80:    sw	$zero, 0xbc($a0)
0x01c00c84:    addiu	$v1, $t0, 0
0x01c00c88:    addiu	$v0, $a3, 0
0x01c00c8c:    j	0x1c00ca4
0x01c00c90:    addiu	$a0, $a2, 0
0x01c00c94:    lw	$t8, ($v0)
0x01c00c98:    addiu	$v0, $v0, 4
0x01c00c9c:    sw	$t8, ($v1)
0x01c00ca0:    addiu	$v1, $v1, 4
0x01c00ca4:    sltu	$t9, $v0, $a0
0x01c00ca8:    bnez	$t9, 0x1c00c94
0x01c00cac:    lui	$ra, 0x81b0
0x01c00cb0:    lui	$v0, 0x81b0
0x01c00cb4:    addiu	$v0, $v0, 0
0x01c00cb8:    j	0x1c00cc8
0x01c00cbc:    addiu	$v1, $ra, 0
0x01c00cc0:    sw	$zero, ($v0)
0x01c00cc4:    addiu	$v0, $v0, 4
0x01c00cc8:    sltu	$a1, $v0, $v1
0x01c00ccc:    bnez	$a1, 0x1c00cc0
0x01c00cd0:    lui	$a3, 0
0x01c00cd4:    lui	$v1, 0x81c0
0x01c00cd8:    lui	$a2, 0
0x01c00cdc:    addiu	$v1, $v1, 0x280
0x01c00ce0:    addiu	$v0, $a3, 0
0x01c00ce4:    j	0x1c00cfc
0x01c00ce8:    addiu	$a0, $a2, 0
0x01c00cec:    lw	$t0, ($v0)
0x01c00cf0:    addiu	$v0, $v0, 4
0x01c00cf4:    sw	$t0, ($v1)
0x01c00cf8:    addiu	$v1, $v1, 4
0x01c00cfc:    sltu	$t1, $v0, $a0
0x01c00d00:    bnez	$t1, 0x1c00cec
0x01c00d04:    lui	$t8, 0x81c0
0x01c00d08:    lui	$t2, 0
0x01c00d0c:    lui	$a0, 0
0x01c00d10:    addiu	$v1, $t8, 0x280
0x01c00d14:    addiu	$v0, $t2, 0
0x01c00d18:    j	0x1c00d30
0x01c00d1c:    addiu	$a0, $a0, 0
0x01c00d20:    lw	$t9, ($v0)
0x01c00d24:    addiu	$v0, $v0, 4
0x01c00d28:    sw	$t9, ($v1)
0x01c00d2c:    addiu	$v1, $v1, 4
0x01c00d30:    sltu	$ra, $v0, $a0
0x01c00d34:    bnez	$ra, 0x1c00d20
0x01c00d38:    lui	$a1, 0x81c0
0x01c00d3c:    lui	$v0, 0x81c0
0x01c00d40:    addiu	$v0, $v0, 0x5ab0
0x01c00d44:    j	0x1c00d54
0x01c00d48:    addiu	$v1, $a1, 0x6f50
0x01c00d4c:    sw	$zero, ($v0)
0x01c00d50:    addiu	$v0, $v0, 4
0x01c00d54:    sltu	$a2, $v0, $v1
0x01c00d58:    bnez	$a2, 0x1c00d4c
0x01c00d5c:    lui	$t0, 0
0x01c00d60:    lui	$v1, 0x8200
0x01c00d64:    lui	$a3, 0
0x01c00d68:    addiu	$v1, $v1, 0
0x01c00d6c:    addiu	$v0, $t0, 0
0x01c00d70:    j	0x1c00d88
0x01c00d74:    addiu	$a0, $a3, 0
0x01c00d78:    lw	$t1, ($v0)
0x01c00d7c:    addiu	$v0, $v0, 4
0x01c00d80:    sw	$t1, ($v1)
0x01c00d84:    addiu	$v1, $v1, 4
0x01c00d88:    sltu	$t2, $v0, $a0
0x01c00d8c:    bnez	$t2, 0x1c00d78
0x01c00d90:    lui	$t8, 0x8200
0x01c00d94:    lui	$a0, 0x8202
0x01c00d98:    addiu	$v0, $t8, 0
0x01c00d9c:    j	0x1c00dac
0x01c00da0:    addiu	$v1, $a0, -0x8000
0x01c00da4:    sw	$zero, ($v0)
0x01c00da8:    addiu	$v0, $v0, 4
0x01c00dac:    sltu	$t9, $v0, $v1
0x01c00db0:    bnez	$t9, 0x1c00da4
0x01c00db4:    lui	$a2, 0x81e0
0x01c00db8:    lui	$v0, 0x1120
0x01c00dbc:    lw	$a1, 0x4ff8($a2)
0x01c00dc0:    ori	$ra, $v0, 0x1201
0x01c00dc4:    beq	$a1, $ra, 0x1c00ddc
0x01c00dc8:    nop
0x01c00dcc:    jalx	0x1c00a34
0x01c00dd0:    addiu	$a0, $zero, 0x54
0x01c00dd4:    j	0x1c00dd4
0x01c00dd8:    nop
0x01c00ddc:    ori	$k1, $zero, 0xe001
0x01c00de0:    mtc0	$zero, $t5, 0
0x01c00de4:    nop
0x01c00de8:    mtc0	$k1, $t4, 0
0x01c00dec:    addiu	$k1, $zero, 1
0x01c00df0:    jalx	0x1c00a34
0x01c00df4:    addiu	$a0, $zero, 0x57
0x01c00df8:    jalx	0x1c01a64
0x01c00dfc:    nop
0x01c00e00:    jalx	0x1c0539c
0x01c00e04:    move	$a0, $v0
0x01c00e08:    lui	$t2, 0xa1a0
0x01c00e0c:    lui	$t0, 0xb4ea
0x01c00e10:    addiu	$v1, $zero, 0x2f01
0x01c00e14:    ori	$t1, $t2, 0xd000
0x01c00e18:    ori	$a3, $t0, 0xb007
0x01c00e1c:    sw	$v1, 0x44($t1)
0x01c00e20:    beq	$s0, $a3, 0x1c00e44
0x01c00e24:    lui	$t8, 0xca1b
0x01c00e28:    ori	$a0, $t8, 0xca1b
0x01c00e2c:    bne	$s0, $a0, 0x1c00e54
0x01c00e30:    move	$a0, $zero
0x01c00e34:    jalx	0x1c019a0
0x01c00e38:    move	$a1, $zero
0x01c00e3c:    j	0x1c00e5c
0x01c00e40:    nop
0x01c00e44:    lw	$ra, 0x14($sp)
0x01c00e48:    lw	$s0, 0x10($sp)
0x01c00e4c:    j	0x1c00b8c
0x01c00e50:    addiu	$sp, $sp, 0x18
0x01c00e54:    jal	0x1c011cc
0x01c00e58:    move	$a1, $zero
0x01c00e5c:    lw	$ra, 0x14($sp)
0x01c00e60:    lw	$s0, 0x10($sp)
0x01c00e64:    jr	$ra
0x01c00e68:    addiu	$sp, $sp, 0x18
0x01c00e6c:    .word	0xd10e63f8 ; unknown opcode/data
0x01c00e70:    .word	0x620fd00d ; unknown opcode/data
0x01c00e74:    .word	0xb01f9de1 ; unknown opcode/data
0x01c00e78:    lwr	$zero, -0x4ee1($v0)
0x01c00e7c:    .word	0x9d60d70a ; unknown opcode/data
0x01c00e80:    .word	0xd3046d01 ; unknown opcode/data
0x01c00e84:    ldc2	$0, -0x27be($t5)
0x01c00e88:    .word	0x6c012c2d ; unknown opcode/data
0x01c00e8c:    .word	0x651cb71b ; unknown opcode/data
0x01c00e90:    .word	0x6778260b ; unknown opcode/data
0x01c00e94:    .word	0x6787b51a ; unknown opcode/data
0x01c00e98:    ldc1	$f6, -0x2df9($t8)
0x01c00e9c:    .word	0xd305ee40 ; unknown opcode/data
0x01c00ea0:    lhu	$a2, -0x6dfb($t8)
0x01c00ea4:    lbu	$a3, 0x651a($s0)
0x01c00ea8:    lhu	$a0, -0x49ea($t0)
0x01c00eac:    sdc1	$f0, -0x6180($zero)
0x01c00eb0:    .word	0x610cd9ac ; unknown opcode/data
0x01c00eb4:    lhu	$a0, -0x6af6($zero)
0x01c00eb8:    ldc2	$24, -0xc00($t5)
0x01c00ebc:    ldc1	$f5, -0x2df9($s0)
0x01c00ec0:    .word	0x01e81a03 ; unknown opcode/data
0x01c00ec4:    lhu	$a2, -0x28fa($t8)
0x01c00ec8:    lbu	$a3, -0x69fb($s0)
0x01c00ecc:    .word	0x6e009e60 ; unknown opcode/data
0x01c00ed0:    sw	$zero, -0x2640($k1)
0x01c00ed4:    ldc2	$0, -0x50a0($v0)
0x01c00ed8:    lwr	$zero, -0x68f1($v0)
0x01c00edc:    lbu	$t5, -0x6ef2($zero)
0x01c00ee0:    .word	0x6308ef00 ; unknown opcode/data
0x01c00ee4:    .word	0x61027401 ; unknown opcode/data
0x01c00ee8:    bne	$fp, $s2, 0x1beeb08
0x01c00eec:    bne	$fp, $s0, 0x1c1caf0
0x01c00ef0:    sb	$zero, -0x4000($t5)
0x01c00ef4:    sb	$zero, 0x4000($t5)
0x01c00ef8:    swl	$zero, ($zero)
0x01c00efc:    sb	$t4, 4($t4)
0x01c00f00:    sb	$t4, ($t4)
0x01c00f04:    sb	$zero, ($s0)
0x01c00f08:    swc2	$0, -0x4dfe($at)
0x01c00f0c:    .word	0x65009a45 ; unknown opcode/data
0x01c00f10:    sb	$zero, 0x2000($t5)
0x01c00f14:    sdc1	$f31, -0x4df9($ra)
0x01c00f18:    swc1	$f25, 0x6b1f($v0)
0x01c00f1c:    .word	0x6c01aee0 ; unknown opcode/data
0x01c00f20:    .word	0xdd80ebec ; unknown opcode/data
0x01c00f24:    .word	0x9d40ce60 ; unknown opcode/data
0x01c00f28:    swc2	$0, 0x6a00($at)
0x01c00f2c:    .word	0x6500dd40 ; unknown opcode/data
0x01c00f30:    msub	$zero, $s0
0x01c00f34:    .word	0xd00463fd ; unknown opcode/data
0x01c00f38:    .word	0x681ff7ff ; unknown opcode/data
0x01c00f3c:    .word	0xf1e0e8ac ; unknown opcode/data
0x01c00f40:    .word	0xed8c6d1f ; unknown opcode/data
0x01c00f44:    andi	$zero, $s3, 0x33a0
0x01c00f48:    swc2	$13, 0x6205($v0)
0x01c00f4c:    .word	0x03fd1a03 ; unknown opcode/data
0x01c00f50:    addi	$gp, $s7, 0x6c00
0x01c00f54:    .word	0x67b06c00 ; unknown opcode/data
0x01c00f58:    bgez	$zero, 0x1c07768
0x01c00f5c:    addi	$s6, $s7, 0x67c4
0x01c00f60:    .word	0x03f91a03 ; unknown opcode/data
0x01c00f64:    addi	$gp, $s7, 0x6c00
0x01c00f68:    lbu	$a0, -0x68fb($zero)
0x01c00f6c:    .word	0x6303ef00 ; unknown opcode/data
0x01c00f70:    .word	0xd00563fc ; unknown opcode/data
0x01c00f74:    .word	0xd1066207 ; unknown opcode/data
0x01c00f78:    lwr	$zero, -0x4ce9($k0)
0x01c00f7c:    lwr	$zero, 0x6704($s1)
0x01c00f80:    .word	0x610b7401 ; unknown opcode/data
0x01c00f84:    j	0xcf8680c
0x01c00f88:    .word	0xb3146500 ; unknown opcode/data
0x01c00f8c:    .word	0x6e02ab80 ; unknown opcode/data
0x01c00f90:    swc2	$11, -0x48ed($s6)
0x01c00f94:    swc2	$12, -0x5060($s4)
0x01c00f98:    .word	0x6d001008 ; unknown opcode/data
0x01c00f9c:    .word	0xb30f2c07 ; unknown opcode/data
0x01c00fa0:    swl	$zero, -0x4df0($gp)
0x01c00fa4:    .word	0x6a01aaa0 ; unknown opcode/data
0x01c00fa8:    lwc2	$0, -0x1573($k0)
0x01c00fac:    jal	0x684680c
0x01c00fb0:    .word	0xb30a6c18 ; unknown opcode/data
0x01c00fb4:    .word	0x1a03aba0 ; unknown opcode/data
0x01c00fb8:    .word	0x6c170da1 ; unknown opcode/data
0x01c00fbc:    .word	0x1a032803 ; unknown opcode/data
0x01c00fc0:    .word	0x65000b2b ; unknown opcode/data
0x01c00fc4:    lwr	$zero, -0x4ffc($a1)
0x01c00fc8:    lhu	$a3, -0x22e0($t8)
0x01c00fcc:    lbu	$a1, -0x6efa($zero)
0x01c00fd0:    .word	0x6304ef00 ; unknown opcode/data
0x01c00fd4:    lb	$zero, 0x5574($t6)
0x01c00fd8:    lb	$zero, 0x557c($t6)
0x01c00fdc:    lb	$zero, 0x557e($t6)
0x01c00fe0:    lb	$zero, 0x557a($t6)
0x01c00fe4:    .word	0x620563fd ; unknown opcode/data
0x01c00fe8:    .word	0x05181b03 ; unknown opcode/data
0x01c00fec:    lhu	$a1, 0x6500($t8)
0x01c00ff0:    .word	0x6303ef00 ; unknown opcode/data
0x01c00ff4:    .word	0x620563fd ; unknown opcode/data
0x01c00ff8:    .word	0x05051b03 ; unknown opcode/data
0x01c00ffc:    lhu	$a1, 0x6500($t8)
0x01c01000:    .word	0x6303ef00 ; unknown opcode/data
0x01c01004:    .word	0x620563fd ; unknown opcode/data
0x01c01008:    .word	0xb20bd004 ; unknown opcode/data
0x01c0100c:    lwr	$zero, 0x6bff($s2)
0x01c01010:    .word	0xb60aebcc ; unknown opcode/data
0x01c01014:    .word	0x9e0572ff ; unknown opcode/data
0x01c01018:    swc2	$14, 0x6004($s4)
0x01c0101c:    .word	0x6a002202 ; unknown opcode/data
0x01c01020:    .word	0x1b032b03 ; unknown opcode/data
0x01c01024:    .word	0x67c304d3 ; unknown opcode/data
0x01c01028:    ldc2	$5, -0x4cfc($t8)
0x01c0102c:    lbu	$a0, -0x68fb($zero)
0x01c01030:    .word	0x6303ef00 ; unknown opcode/data
0x01c01034:    lb	$zero, 0x5580($t6)
0x01c01038:    sb	$zero, 0x1000($t5)
0x01c0103c:    .word	0x620563fd ; unknown opcode/data
0x01c01040:    .word	0x9ea0b606 ; unknown opcode/data
0x01c01044:    j	0xd58680c
0x01c01048:    .word	0xb2059d40 ; unknown opcode/data
0x01c0104c:    .word	0xb306b405 ; unknown opcode/data
0x01c01050:    ldc2	$1, -0x2580($s3)
0x01c01054:    .word	0x650017ff ; unknown opcode/data
0x01c01058:    lb	$zero, 0x5574($t6)
0x01c0105c:    sb	$zero, ($t5)
0x01c01060:    movt	$zero, $a1, $fcc1
0x01c01064:    lb	$zero, ($zero)
0x01c01068:    .word	0xd00463fd ; unknown opcode/data
0x01c0106c:    .word	0x1a036205 ; unknown opcode/data
0x01c01070:    .word	0x650003c2 ; unknown opcode/data
0x01c01074:    .word	0x1a036c01 ; unknown opcode/data
0x01c01078:    .word	0x6702067c ; unknown opcode/data
0x01c0107c:    .word	0x03c21a03 ; unknown opcode/data
0x01c01080:    sdc1	$f3, 0x6500($k0)
0x01c01084:    swc2	$3, 0x4060($s3)
0x01c01088:    .word	0x1a0361f9 ; unknown opcode/data
0x01c0108c:    .word	0x6c00067c ; unknown opcode/data
0x01c01090:    .word	0x040f1a03 ; unknown opcode/data
0x01c01094:    lhu	$a1, 0x6500($t8)
0x01c01098:    .word	0xef009004 ; unknown opcode/data
0x01c0109c:    .word	0x65006303 ; unknown opcode/data
0x01c010a0:    addiu	$sp, $sp, -0x28
0x01c010a4:    lui	$v0, 0x81c0
0x01c010a8:    lui	$t0, 0x81c0
0x01c010ac:    lui	$a3, 0x81c0
0x01c010b0:    lui	$a2, 0x81c0
0x01c010b4:    sw	$ra, 0x24($sp)
0x01c010b8:    addiu	$v0, $v0, 0x55a4
0x01c010bc:    addiu	$t0, $t0, 0x55bc
0x01c010c0:    addiu	$a3, $a3, 0x55bc
0x01c010c4:    j	0x1c010f8
0x01c010c8:    addiu	$a2, $a2, 0x55cc
0x01c010cc:    lw	$t1, ($v0)
0x01c010d0:    lw	$a0, ($v1)
0x01c010d4:    addiu	$v1, $v1, 4
0x01c010d8:    sw	$a0, ($t1)
0x01c010dc:    lw	$a1, ($t1)
0x01c010e0:    nop
0x01c010e4:    bne	$a1, $a0, 0x1c01180
0x01c010e8:    nop
0x01c010ec:    bne	$v1, $a2, 0x1c010cc
0x01c010f0:    nop
0x01c010f4:    addiu	$v0, $v0, 4
0x01c010f8:    bne	$v0, $t0, 0x1c010ec
0x01c010fc:    move	$v1, $a3
0x01c01100:    jalx	0x1c01cec
0x01c01104:    addiu	$a0, $zero, 1
0x01c01108:    lui	$a0, 0x3f
0x01c0110c:    ori	$t0, $a0, 0xff00
0x01c01110:    lui	$a3, 0x3c
0x01c01114:    addu	$t9, $v0, $t0
0x01c01118:    addu	$a2, $v0, $a3
0x01c0111c:    addiu	$t8, $zero, 0x100
0x01c01120:    lui	$t2, 0x81c0
0x01c01124:    lui	$v1, 0x81c0
0x01c01128:    sw	$a2, 0x10($sp)
0x01c0112c:    sw	$t9, 0x18($sp)
0x01c01130:    sw	$t8, 0x1c($sp)
0x01c01134:    sw	$t8, 0x14($sp)
0x01c01138:    addiu	$t2, $t2, 0x55cc
0x01c0113c:    addiu	$t1, $v1, 0x55bc
0x01c01140:    addiu	$v0, $sp, 0x10
0x01c01144:    j	0x1c011b0
0x01c01148:    addiu	$t0, $sp, 0x20
0x01c0114c:    lw	$a0, ($v0)
0x01c01150:    lw	$ra, 4($v0)
0x01c01154:    j	0x1c01194
0x01c01158:    addu	$t8, $a0, $ra
0x01c0115c:    lw	$a3, ($v1)
0x01c01160:    addiu	$v1, $v1, 4
0x01c01164:    sw	$a3, ($a1)
0x01c01168:    lw	$t9, ($a1)
0x01c0116c:    nop
0x01c01170:    beq	$t9, $a3, 0x1c01188
0x01c01174:    nop
0x01c01178:    jalx	0x1e02c84
0x01c0117c:    nop
0x01c01180:    j	0x1c011bc
0x01c01184:    move	$v0, $zero
0x01c01188:    bne	$v1, $t2, 0x1c0115c
0x01c0118c:    nop
0x01c01190:    move	$a0, $a2
0x01c01194:    addiu	$a2, $a0, 4
0x01c01198:    sltu	$a1, $t8, $a2
0x01c0119c:    bnez	$a1, 0x1c011ac
0x01c011a0:    move	$v1, $t1
0x01c011a4:    j	0x1c01188
0x01c011a8:    move	$a1, $a0
0x01c011ac:    addiu	$v0, $v0, 8
0x01c011b0:    bne	$v0, $t0, 0x1c0114c
0x01c011b4:    nop
0x01c011b8:    addiu	$v0, $zero, 1
0x01c011bc:    lw	$ra, 0x24($sp)
0x01c011c0:    nop
0x01c011c4:    jr	$ra
0x01c011c8:    addiu	$sp, $sp, 0x28
0x01c011cc:    lui	$t1, 0x81c0
0x01c011d0:    addiu	$t0, $t1, 0x5954
0x01c011d4:    lui	$a2, 0x2000
0x01c011d8:    addiu	$sp, $sp, -0x70
0x01c011dc:    or	$a0, $t0, $a2
0x01c011e0:    lui	$a3, 0xd9ef
0x01c011e4:    lui	$a1, 0x632
0x01c011e8:    sw	$a0, 0x40($sp)
0x01c011ec:    ori	$v1, $a3, 0x45
0x01c011f0:    ori	$a1, $a1, 0xea00
0x01c011f4:    addiu	$a0, $zero, 0x1e
0x01c011f8:    move	$a2, $zero
0x01c011fc:    sw	$ra, 0x6c($sp)
0x01c01200:    sw	$s1, 0x68($sp)
0x01c01204:    sw	$s0, 0x64($sp)
0x01c01208:    sw	$v1, 0x28($sp)
0x01c0120c:    sw	$zero, 0x24($sp)
0x01c01210:    sw	$zero, 0x2c($sp)
0x01c01214:    jalx	0x1c02400
0x01c01218:    sw	$zero, 0x30($sp)
0x01c0121c:    lw	$v0, 0x40($sp)
0x01c01220:    nop
0x01c01224:    sw	$zero, ($v0)
0x01c01228:    sw	$zero, 0x14($v0)
0x01c0122c:    lui	$k1, 0x40
0x01c01230:    ori	$k1, $k1, 0xc001
0x01c01234:    mtc0	$zero, $t5, 0
0x01c01238:    nop
0x01c0123c:    mtc0	$k1, $t4, 0
0x01c01240:    jalx	0x1c006a8
0x01c01244:    addiu	$k1, $zero, 1
0x01c01248:    jalx	0x1c031e4
0x01c0124c:    move	$a0, $v0
0x01c01250:    jal	0x1c010a0
0x01c01254:    nop
0x01c01258:    bnez	$v0, 0x1c012e0
0x01c0125c:    lui	$t8, 0x81c0
0x01c01260:    jalx	0x1e02c84
0x01c01264:    addiu	$a0, $zero, 0xc0
0x01c01268:    jalx	0x1c01fc8
0x01c0126c:    addiu	$a0, $zero, 1
0x01c01270:    jalx	0x1c03950
0x01c01274:    move	$a0, $zero
0x01c01278:    jalx	0x1c00b10
0x01c0127c:    ori	$a0, $zero, 0x8000
0x01c01280:    jalx	0x1c03950
0x01c01284:    addiu	$a0, $zero, 1
0x01c01288:    jalx	0x1c00b10
0x01c0128c:    addiu	$a0, $zero, 0xa
0x01c01290:    jalx	0x1c01fc8
0x01c01294:    move	$a0, $zero
0x01c01298:    jalx	0x1c00b10
0x01c0129c:    addiu	$a0, $zero, 0xa
0x01c012a0:    jalx	0x1c006a8
0x01c012a4:    nop
0x01c012a8:    jalx	0x1c031e4
0x01c012ac:    move	$a0, $v0
0x01c012b0:    jalx	0x1c006e8
0x01c012b4:    nop
0x01c012b8:    jalx	0x1c00b28
0x01c012bc:    move	$a0, $v0
0x01c012c0:    jal	0x1c010a0
0x01c012c4:    nop
0x01c012c8:    bnez	$v0, 0x1c012e0
0x01c012cc:    lui	$t8, 0x81c0
0x01c012d0:    jalx	0x1e02c84
0x01c012d4:    addiu	$a0, $zero, 0xce
0x01c012d8:    j	0x1c012d8
0x01c012dc:    nop
0x01c012e0:    lui	$s1, 0x81c0
0x01c012e4:    addiu	$a1, $t8, 0x5940
0x01c012e8:    addiu	$a2, $s1, 0x5950
0x01c012ec:    jalx	0x1c01d4c
0x01c012f0:    addiu	$a0, $zero, 0x14
0x01c012f4:    lui	$t2, 0x81c0
0x01c012f8:    addiu	$a0, $t2, 0x5dc4
0x01c012fc:    move	$a1, $zero
0x01c01300:    move	$a2, $zero
0x01c01304:    addiu	$s0, $zero, 1
0x01c01308:    jalx	0x1e03224
0x01c0130c:    sw	$s0, 0x5dc4($t2)
0x01c01310:    jalx	0x1e02c84
0x01c01314:    addiu	$a0, $zero, 0xf0
0x01c01318:    jalx	0x1c0498c
0x01c0131c:    move	$s1, $zero
0x01c01320:    jalx	0x1e02c84
0x01c01324:    move	$a0, $v0
0x01c01328:    sw	$zero, 0x3c($sp)
0x01c0132c:    sw	$zero, 0x38($sp)
0x01c01330:    lw	$ra, 0x40($sp)
0x01c01334:    addiu	$t9, $zero, 0x14
0x01c01338:    mtlo	$ra
0x01c0133c:    addiu	$a0, $zero, 8
0x01c01340:    addiu	$v1, $zero, 2
0x01c01344:    madd	$s1, $t9
0x01c01348:    mflo	$s0
0x01c0134c:    sw	$v1, 0x58($sp)
0x01c01350:    jalx	0x1e03114
0x01c01354:    sw	$a0, 0x44($sp)
0x01c01358:    jalx	0x1e02b28
0x01c0135c:    nop
0x01c01360:    lw	$v0, ($s0)
0x01c01364:    addiu	$a3, $zero, 5
0x01c01368:    lw	$v1, 0x58($sp)
0x01c0136c:    lw	$a0, 0x44($sp)
0x01c01370:    beq	$v0, $a3, 0x1c01638
0x01c01374:    sltiu	$a1, $v0, 6
0x01c01378:    beqz	$a1, 0x1c013cc
0x01c0137c:    nop
0x01c01380:    beq	$v0, $v1, 0x1c01590
0x01c01384:    sltiu	$a1, $v0, 3
0x01c01388:    beqz	$a1, 0x1c013ac
0x01c0138c:    nop
0x01c01390:    beqz	$v0, 0x1c0134c
0x01c01394:    nop
0x01c01398:    addiu	$v1, $zero, 1
0x01c0139c:    bne	$v0, $v1, 0x1c01938
0x01c013a0:    addiu	$t8, $zero, -0x63
0x01c013a4:    j	0x1c01420
0x01c013a8:    nop
0x01c013ac:    addiu	$a1, $zero, 3
0x01c013b0:    beq	$v0, $a1, 0x1c01750
0x01c013b4:    addiu	$t0, $zero, -0x63
0x01c013b8:    addiu	$a0, $zero, 4
0x01c013bc:    bne	$v0, $a0, 0x1c01938
0x01c013c0:    addiu	$t8, $zero, -0x63
0x01c013c4:    j	0x1c01418
0x01c013c8:    addiu	$v1, $sp, 0x24
0x01c013cc:    beq	$v0, $a0, 0x1c0175c
0x01c013d0:    sltiu	$a2, $v0, 9
0x01c013d4:    addiu	$t0, $v0, 0x64
0x01c013d8:    beqz	$a2, 0x1c013fc
0x01c013dc:    sltiu	$a1, $t0, 4
0x01c013e0:    addiu	$a2, $zero, 6
0x01c013e4:    beq	$v0, $a2, 0x1c0140c
0x01c013e8:    addiu	$t1, $zero, 7
0x01c013ec:    bne	$v0, $t1, 0x1c01938
0x01c013f0:    addiu	$t8, $zero, -0x63
0x01c013f4:    j	0x1c0190c
0x01c013f8:    addiu	$ra, $zero, -0x64
0x01c013fc:    beqz	$a1, 0x1c01938
0x01c01400:    addiu	$t8, $zero, -0x63
0x01c01404:    j	0x1c01350
0x01c01408:    sw	$v1, 0x58($sp)
0x01c0140c:    addiu	$v0, $sp, 0x28
0x01c01410:    j	0x1c015c8
0x01c01414:    move	$v1, $zero
0x01c01418:    j	0x1c018b4
0x01c0141c:    move	$t0, $zero
0x01c01420:    lw	$v0, 0x10($s0)
0x01c01424:    nop
0x01c01428:    bgez	$v0, 0x1c014f0
0x01c0142c:    nop
0x01c01430:    lw	$t2, 8($s0)
0x01c01434:    addiu	$a0, $sp, 0x18
0x01c01438:    sw	$t2, 0x18($sp)
0x01c0143c:    lw	$ra, 0xc($s0)
0x01c01440:    sw	$zero, 0x20($sp)
0x01c01444:    sh	$ra, 0x1c($sp)
0x01c01448:    jalx	0x1c01c2c
0x01c0144c:    nop
0x01c01450:    jalx	0x1c01b84
0x01c01454:    addiu	$a0, $sp, 0x10
0x01c01458:    lbu	$v0, 0x10($sp)
0x01c0145c:    lbu	$t1, 0x11($sp)
0x01c01460:    sll	$a1, $v0, 0x10
0x01c01464:    sll	$a2, $t1, 8
0x01c01468:    lw	$t9, 0x10($s0)
0x01c0146c:    lbu	$a0, 0x12($sp)
0x01c01470:    lui	$v1, 0xff
0x01c01474:    or	$t0, $a1, $a2
0x01c01478:    ori	$a3, $v1, 0xffff
0x01c0147c:    or	$t2, $t0, $a0
0x01c01480:    and	$t8, $t9, $a3
0x01c01484:    beq	$t8, $t2, 0x1c01494
0x01c01488:    nop
0x01c0148c:    j	0x1c01534
0x01c01490:    addiu	$v0, $zero, -0x62
0x01c01494:    lw	$a0, 4($s0)
0x01c01498:    jalx	0x1c02f6c
0x01c0149c:    nop
0x01c014a0:    lui	$t8, 0x2000
0x01c014a4:    or	$v0, $v0, $t8
0x01c014a8:    move	$a1, $zero
0x01c014ac:    move	$a0, $zero
0x01c014b0:    addiu	$a3, $zero, -1
0x01c014b4:    j	0x1c014d4
0x01c014b8:    addiu	$a2, $zero, -0x61
0x01c014bc:    lw	$t9, ($t0)
0x01c014c0:    nop
0x01c014c4:    beq	$t9, $a3, 0x1c014d4
0x01c014c8:    addiu	$a0, $a0, 4
0x01c014cc:    sw	$a2, ($s0)
0x01c014d0:    addiu	$a1, $zero, 1
0x01c014d4:    lw	$t1, 0xc($s0)
0x01c014d8:    nop
0x01c014dc:    sltu	$v1, $a0, $t1
0x01c014e0:    bnez	$v1, 0x1c014bc
0x01c014e4:    addu	$t0, $a0, $v0
0x01c014e8:    bnez	$a1, 0x1c01578
0x01c014ec:    nop
0x01c014f0:    lw	$a0, 4($s0)
0x01c014f4:    lw	$a1, 0xc($s0)
0x01c014f8:    lw	$a3, 8($s0)
0x01c014fc:    jalx	0x1c02d68
0x01c01500:    addiu	$a2, $sp, 0x14
0x01c01504:    lw	$t0, 0x14($sp)
0x01c01508:    sw	$v0, 0x38($sp)
0x01c0150c:    sw	$t0, 0xc($s0)
0x01c01510:    lw	$a3, 0x38($sp)
0x01c01514:    nop
0x01c01518:    bnez	$a3, 0x1c01534
0x01c0151c:    addiu	$v0, $zero, -0x63
0x01c01520:    addiu	$v0, $sp, 0x28
0x01c01524:    move	$v1, $zero
0x01c01528:    lw	$a1, 0x3c($sp)
0x01c0152c:    j	0x1c01560
0x01c01530:    addiu	$a0, $zero, 1
0x01c01534:    sw	$v0, ($s0)
0x01c01538:    j	0x1c01578
0x01c0153c:    nop
0x01c01540:    lw	$a2, -4($v0)
0x01c01544:    lw	$ra, 4($s0)
0x01c01548:    nop
0x01c0154c:    bne	$ra, $a2, 0x1c0155c
0x01c01550:    addiu	$v0, $v0, 8
0x01c01554:    sllv	$t2, $a0, $v1
0x01c01558:    or	$a1, $a1, $t2
0x01c0155c:    addiu	$v1, $v1, 1
0x01c01560:    lw	$t8, ($v0)
0x01c01564:    nop
0x01c01568:    bnez	$t8, 0x1c01540
0x01c0156c:    nop
0x01c01570:    j	0x1c0161c
0x01c01574:    sw	$a1, 0x3c($sp)
0x01c01578:    jalx	0x1e02c84
0x01c0157c:    addiu	$a0, $s1, 0xe0
0x01c01580:    lw	$a1, 0x38($sp)
0x01c01584:    lui	$s0, 0xef0
0x01c01588:    j	0x1c01948
0x01c0158c:    subu	$a0, $s0, $a1
0x01c01590:    lw	$a0, 4($s0)
0x01c01594:    jalx	0x1c02e9c
0x01c01598:    move	$a1, $zero
0x01c0159c:    beqz	$v0, 0x1c0161c
0x01c015a0:    sw	$v0, 0x38($sp)
0x01c015a4:    addiu	$t9, $zero, -0x63
0x01c015a8:    addiu	$a0, $s1, 0xe0
0x01c015ac:    jalx	0x1e02c84
0x01c015b0:    sw	$t9, ($s0)
0x01c015b4:    lw	$v0, 0x38($sp)
0x01c015b8:    lui	$a0, 0xee0
0x01c015bc:    j	0x1c01948
0x01c015c0:    subu	$a0, $a0, $v0
0x01c015c4:    addiu	$v1, $v1, 1
0x01c015c8:    lw	$t1, ($v0)
0x01c015cc:    nop
0x01c015d0:    bnez	$t1, 0x1c015c4
0x01c015d4:    addiu	$v0, $v0, 8
0x01c015d8:    lw	$a2, 8($s0)
0x01c015dc:    lui	$t0, 0x2000
0x01c015e0:    or	$v0, $a2, $t0
0x01c015e4:    sll	$a3, $v1, 3
0x01c015e8:    addu	$a1, $a3, $v0
0x01c015ec:    j	0x1c01610
0x01c015f0:    addiu	$a0, $sp, 0x24
0x01c015f4:    lw	$t2, ($a0)
0x01c015f8:    nop
0x01c015fc:    sw	$t2, ($v0)
0x01c01600:    lw	$ra, 4($a0)
0x01c01604:    addiu	$a0, $a0, 8
0x01c01608:    sw	$ra, 4($v0)
0x01c0160c:    addiu	$v0, $v0, 8
0x01c01610:    bne	$v0, $a1, 0x1c015f4
0x01c01614:    nop
0x01c01618:    sw	$v1, 0xc($s0)
0x01c0161c:    addiu	$v1, $zero, -0x64
0x01c01620:    addiu	$a0, $s1, 0xf0
0x01c01624:    sw	$v1, ($s0)
0x01c01628:    jalx	0x1e02c84
0x01c0162c:    xori	$s1, $s1, 1
0x01c01630:    j	0x1c01330
0x01c01634:    nop
0x01c01638:    sw	$zero, 0x14($sp)
0x01c0163c:    lw	$v0, 8($s0)
0x01c01640:    lw	$t1, 8($s0)
0x01c01644:    lw	$t9, 8($s0)
0x01c01648:    lui	$a0, 0x2000
0x01c0164c:    addiu	$t8, $t1, 4
0x01c01650:    addiu	$a1, $t9, 8
0x01c01654:    or	$a1, $a1, $a0
0x01c01658:    or	$a3, $v0, $a0
0x01c0165c:    or	$a2, $t8, $a0
0x01c01660:    addiu	$t0, $zero, -1
0x01c01664:    move	$v1, $zero
0x01c01668:    j	0x1c01724
0x01c0166c:    addiu	$t1, $zero, -1
0x01c01670:    lw	$a0, ($a3)
0x01c01674:    sw	$v1, 0x58($sp)
0x01c01678:    sw	$a2, 0x50($sp)
0x01c0167c:    sw	$t0, 0x54($sp)
0x01c01680:    sw	$ra, 0x48($sp)
0x01c01684:    sw	$a1, 0x4c($sp)
0x01c01688:    jalx	0x1c02f6c
0x01c0168c:    sw	$t1, 0x44($sp)
0x01c01690:    lui	$t1, 0x2000
0x01c01694:    or	$t9, $v0, $t1
0x01c01698:    lw	$a1, 0x50($sp)
0x01c0169c:    sw	$t9, 0x18($sp)
0x01c016a0:    lw	$v0, ($a1)
0x01c016a4:    addiu	$a0, $sp, 0x18
0x01c016a8:    sh	$v0, 0x1c($sp)
0x01c016ac:    jalx	0x1c01c2c
0x01c016b0:    sw	$zero, 0x20($sp)
0x01c016b4:    jalx	0x1c01b84
0x01c016b8:    addiu	$a0, $sp, 0x10
0x01c016bc:    lbu	$v1, 0x11($sp)
0x01c016c0:    lbu	$a0, 0x10($sp)
0x01c016c4:    lw	$a1, 0x4c($sp)
0x01c016c8:    sll	$a2, $v1, 8
0x01c016cc:    lbu	$t0, 0x12($sp)
0x01c016d0:    sll	$t2, $a0, 0x10
0x01c016d4:    or	$a3, $t2, $a2
0x01c016d8:    lw	$t8, ($a1)
0x01c016dc:    or	$v0, $a3, $t0
0x01c016e0:    lw	$v1, 0x58($sp)
0x01c016e4:    lw	$a2, 0x50($sp)
0x01c016e8:    lw	$a3, 0x48($sp)
0x01c016ec:    lw	$t0, 0x54($sp)
0x01c016f0:    lw	$t1, 0x44($sp)
0x01c016f4:    beq	$t8, $v0, 0x1c01718
0x01c016f8:    nop
0x01c016fc:    lw	$t2, 0x14($sp)
0x01c01700:    nop
0x01c01704:    addiu	$t8, $t2, 1
0x01c01708:    sw	$t8, 0x14($sp)
0x01c0170c:    bne	$t0, $t1, 0x1c01718
0x01c01710:    sw	$v0, ($a1)
0x01c01714:    move	$t0, $v1
0x01c01718:    addiu	$a2, $a2, 0xc
0x01c0171c:    addiu	$a1, $a1, 0xc
0x01c01720:    addiu	$v1, $v1, 1
0x01c01724:    lw	$v0, 0xc($s0)
0x01c01728:    nop
0x01c0172c:    sltu	$a0, $v1, $v0
0x01c01730:    bnez	$a0, 0x1c01670
0x01c01734:    addiu	$ra, $a3, 0xc
0x01c01738:    lw	$a3, 0x14($sp)
0x01c0173c:    nop
0x01c01740:    beqz	$a3, 0x1c01620
0x01c01744:    addiu	$v1, $zero, -0x64
0x01c01748:    sw	$t0, 8($s0)
0x01c0174c:    addiu	$t0, $zero, -0x63
0x01c01750:    sw	$t0, ($s0)
0x01c01754:    j	0x1c01840
0x01c01758:    addiu	$a0, $s1, 0xe0
0x01c0175c:    lw	$v1, 4($s0)
0x01c01760:    lui	$a2, 0x8000
0x01c01764:    or	$v0, $v1, $a2
0x01c01768:    sw	$v0, 0x18($sp)
0x01c0176c:    lbu	$a0, 2($v0)
0x01c01770:    lbu	$t0, 3($v0)
0x01c01774:    sll	$t2, $a0, 0x10
0x01c01778:    sll	$a3, $t0, 0x18
0x01c0177c:    lbu	$t1, 1($v0)
0x01c01780:    lbu	$t8, ($v0)
0x01c01784:    or	$ra, $a3, $t2
0x01c01788:    or	$a1, $ra, $t8
0x01c0178c:    sll	$t9, $t1, 8
0x01c01790:    jalx	0x1c00a34
0x01c01794:    or	$a0, $a1, $t9
0x01c01798:    lw	$v0, 0x18($sp)
0x01c0179c:    addiu	$a2, $zero, 0xca
0x01c017a0:    lbu	$v1, 3($v0)
0x01c017a4:    nop
0x01c017a8:    bne	$v1, $a2, 0x1c01838
0x01c017ac:    addiu	$t1, $zero, -0x64
0x01c017b0:    lbu	$t9, 2($v0)
0x01c017b4:    addiu	$a1, $zero, 0x1b
0x01c017b8:    bne	$t9, $a1, 0x1c01838
0x01c017bc:    nop
0x01c017c0:    lbu	$a3, 1($v0)
0x01c017c4:    lbu	$t2, ($v0)
0x01c017c8:    sll	$t8, $a3, 8
0x01c017cc:    or	$ra, $t8, $t2
0x01c017d0:    slti	$t1, $ra, 0x204
0x01c017d4:    bnez	$t1, 0x1c01620
0x01c017d8:    addiu	$v1, $zero, -0x64
0x01c017dc:    addiu	$a0, $sp, 0x18
0x01c017e0:    addiu	$v0, $zero, 0x1360
0x01c017e4:    sh	$v0, 0x1c($sp)
0x01c017e8:    jalx	0x1c01c2c
0x01c017ec:    sw	$zero, 0x20($sp)
0x01c017f0:    jalx	0x1c01b84
0x01c017f4:    addiu	$a0, $sp, 0x10
0x01c017f8:    lw	$v0, 0x18($sp)
0x01c017fc:    lbu	$a0, 0x10($sp)
0x01c01800:    lbu	$t0, 0x1cf8($v0)
0x01c01804:    nop
0x01c01808:    bne	$a0, $t0, 0x1c01838
0x01c0180c:    addiu	$t1, $zero, -0x64
0x01c01810:    lbu	$v1, 0x11($sp)
0x01c01814:    lbu	$a2, 0x1cf9($v0)
0x01c01818:    nop
0x01c0181c:    bne	$v1, $a2, 0x1c01838
0x01c01820:    nop
0x01c01824:    lbu	$a1, 0x1cfa($v0)
0x01c01828:    lbu	$t9, 0x12($sp)
0x01c0182c:    nop
0x01c01830:    beq	$t9, $a1, 0x1c01620
0x01c01834:    addiu	$v1, $zero, -0x64
0x01c01838:    sw	$t1, ($s0)
0x01c0183c:    addiu	$a0, $s1, 0xb0
0x01c01840:    jalx	0x1e02c84
0x01c01844:    nop
0x01c01848:    j	0x1c01330
0x01c0184c:    nop
0x01c01850:    beqz	$a0, 0x1c018ac
0x01c01854:    sll	$t8, $t0, 3
0x01c01858:    addiu	$t2, $sp, 0x24
0x01c0185c:    lw	$a0, ($v1)
0x01c01860:    addu	$ra, $t2, $t8
0x01c01864:    addiu	$a3, $ra, 4
0x01c01868:    addiu	$a1, $zero, 4
0x01c0186c:    addiu	$a2, $sp, 0x14
0x01c01870:    sw	$v1, 0x58($sp)
0x01c01874:    jalx	0x1c02d68
0x01c01878:    sw	$t0, 0x54($sp)
0x01c0187c:    lw	$v1, 0x58($sp)
0x01c01880:    bnez	$v0, 0x1c018e0
0x01c01884:    nop
0x01c01888:    lw	$a0, ($v1)
0x01c0188c:    jalx	0x1c02f6c
0x01c01890:    nop
0x01c01894:    lw	$v1, 0x58($sp)
0x01c01898:    lw	$a0, ($v0)
0x01c0189c:    lw	$a3, 4($v1)
0x01c018a0:    lw	$t0, 0x54($sp)
0x01c018a4:    bne	$a0, $a3, 0x1c018d4
0x01c018a8:    nop
0x01c018ac:    addiu	$t0, $t0, 1
0x01c018b0:    addiu	$v1, $v1, 8
0x01c018b4:    lw	$a2, 0x3c($sp)
0x01c018b8:    addiu	$t9, $zero, 1
0x01c018bc:    sllv	$a1, $t9, $t0
0x01c018c0:    srlv	$v0, $a2, $t0
0x01c018c4:    bnez	$v0, 0x1c01850
0x01c018c8:    and	$a0, $a1, $a2
0x01c018cc:    j	0x1c01958
0x01c018d0:    addiu	$t2, $zero, -0x64
0x01c018d4:    addiu	$t0, $zero, -0x7f
0x01c018d8:    j	0x1c018e4
0x01c018dc:    sw	$t0, 0x38($sp)
0x01c018e0:    sw	$v0, 0x38($sp)
0x01c018e4:    addiu	$t1, $zero, -0x63
0x01c018e8:    sw	$t1, ($s0)
0x01c018ec:    jalx	0x1e02c84
0x01c018f0:    addiu	$a0, $s1, 0xe0
0x01c018f4:    lw	$v1, 0x38($sp)
0x01c018f8:    lui	$s0, 0xef0
0x01c018fc:    jalx	0x1c00a34
0x01c01900:    subu	$a0, $s0, $v1
0x01c01904:    j	0x1c01330
0x01c01908:    sw	$zero, 0x3c($sp)
0x01c0190c:    sw	$ra, ($s0)
0x01c01910:    jalx	0x1e02c84
0x01c01914:    addiu	$a0, $s1, 0xf0
0x01c01918:    jalx	0x1c01d04
0x01c0191c:    nop
0x01c01920:    jalx	0x1c00b10
0x01c01924:    addiu	$a0, $zero, 3
0x01c01928:    jalx	0x1c01068
0x01c0192c:    nop
0x01c01930:    j	0x1c01330
0x01c01934:    nop
0x01c01938:    addiu	$a0, $s1, 0xd0
0x01c0193c:    jalx	0x1e02c84
0x01c01940:    sw	$t8, ($s0)
0x01c01944:    lui	$a0, 0xeee
0x01c01948:    jalx	0x1c00a34
0x01c0194c:    nop
0x01c01950:    j	0x1c01330
0x01c01954:    nop
0x01c01958:    sw	$t2, ($s0)
0x01c0195c:    jalx	0x1e02c84
0x01c01960:    addiu	$a0, $s1, 0xf0
0x01c01964:    addiu	$a0, $zero, 2
0x01c01968:    jalx	0x1c03970
0x01c0196c:    addiu	$a1, $zero, 7
0x01c01970:    addiu	$a0, $zero, 1
0x01c01974:    jalx	0x1c03970
0x01c01978:    addiu	$a1, $zero, 7
0x01c0197c:    addiu	$a0, $zero, 0xb
0x01c01980:    jalx	0x1c03d2c
0x01c01984:    addiu	$a1, $zero, 1
0x01c01988:    xori	$s1, $s1, 1
0x01c0198c:    sw	$zero, 0x3c($sp)
0x01c01990:    j	0x1c01330
0x01c01994:    sw	$zero, 0x38($sp)
0x01c01998:    .word	0x6500e820 ; unknown opcode/data
0x01c0199c:    .word	0x6500e820 ; unknown opcode/data
0x01c019a0:    .word	0x6a00e820 ; unknown opcode/data
0x01c019a4:    .word	0x6500e820 ; unknown opcode/data
0x01c019a8:    .word	0x6a00e820 ; unknown opcode/data
0x01c019ac:    .word	0x6500e820 ; unknown opcode/data
0x01c019b0:    .word	0x6500e820 ; unknown opcode/data
0x01c019b4:    .word	0x6500e820 ; unknown opcode/data
0x01c019b8:    .word	0x6500e820 ; unknown opcode/data
0x01c019bc:    .word	0x6500e820 ; unknown opcode/data
0x01c019c0:    .word	0x6a01e820 ; unknown opcode/data
0x01c019c4:    .word	0x6500e820 ; unknown opcode/data
0x01c019c8:    .word	0x6500e820 ; unknown opcode/data
0x01c019cc:    .word	0x6500e820 ; unknown opcode/data
0x01c019d0:    .word	0x6a1cf5c0 ; unknown opcode/data
0x01c019d4:    .word	0x6500e820 ; unknown opcode/data
0x01c019d8:    swc2	$0, -0x4dfe($at)
0x01c019dc:    .word	0x65006500 ; unknown opcode/data
0x01c019e0:    lb	$zero, 0x5ac4($t6)
0x01c019e4:    swc2	$0, -0x4dfe($at)
0x01c019e8:    .word	0x65006500 ; unknown opcode/data
0x01c019ec:    lb	$zero, 0x5ac4($t6)
0x01c019f0:    .word	0x6500e820 ; unknown opcode/data
0x01c019f4:    .word	0x6500e820 ; unknown opcode/data
0x01c019f8:    .word	0x6500e820 ; unknown opcode/data
0x01c019fc:    .word	0x6500e820 ; unknown opcode/data
0x01c01a00:    .word	0x6500e820 ; unknown opcode/data
0x01c01a04:    .word	0x6500e820 ; unknown opcode/data
0x01c01a08:    .word	0x6500e820 ; unknown opcode/data
0x01c01a0c:    ldc1	$f2, -0x2aff($s0)
0x01c01a10:    ldc1	$f3, -0x17e0($t8)
0x01c01a14:    .word	0x6500e820 ; unknown opcode/data
0x01c01a18:    .word	0x6500e820 ; unknown opcode/data
0x01c01a1c:    .word	0x6500e820 ; unknown opcode/data
0x01c01a20:    .word	0x6500e820 ; unknown opcode/data
0x01c01a24:    .word	0x6500e820 ; unknown opcode/data
0x01c01a28:    .word	0x6500e820 ; unknown opcode/data
0x01c01a2c:    .word	0x6500e820 ; unknown opcode/data
0x01c01a30:    .word	0x6500e820 ; unknown opcode/data
0x01c01a34:    .word	0x6500e820 ; unknown opcode/data
0x01c01a38:    .word	0x6500e820 ; unknown opcode/data
0x01c01a3c:    .word	0x6500e820 ; unknown opcode/data
0x01c01a40:    .word	0x6500e820 ; unknown opcode/data
0x01c01a44:    .word	0x6500e820 ; unknown opcode/data
0x01c01a48:    .word	0x6500e820 ; unknown opcode/data
0x01c01a4c:    .word	0x6500e820 ; unknown opcode/data
0x01c01a50:    .word	0x6500e820 ; unknown opcode/data
0x01c01a54:    .word	0x6500e820 ; unknown opcode/data
0x01c01a58:    .word	0x6500e820 ; unknown opcode/data
0x01c01a5c:    .word	0x6500e820 ; unknown opcode/data
0x01c01a60:    .word	0x6500e820 ; unknown opcode/data
0x01c01a64:    swc2	$0, -0x4dfe($at)
0x01c01a68:    .word	0x65006500 ; unknown opcode/data
0x01c01a6c:    lb	$zero, 0x55cc($t6)
0x01c01a70:    swc2	$0, -0x4dfe($at)
0x01c01a74:    .word	0x65006500 ; unknown opcode/data
0x01c01a78:    lb	$zero, 0x5648($t6)
0x01c01a7c:    .word	0x620563fd ; unknown opcode/data
0x01c01a80:    bgezall	$s4, 0x1c08290
0x01c01a84:    .word	0x1a036500 ; unknown opcode/data
0x01c01a88:    .word	0x65000694 ; unknown opcode/data
0x01c01a8c:    .word	0x06951a03 ; unknown opcode/data
0x01c01a90:    .word	0x1a036500 ; unknown opcode/data
0x01c01a94:    .word	0x65000696 ; unknown opcode/data
0x01c01a98:    .word	0x06971a03 ; unknown opcode/data
0x01c01a9c:    .word	0x1a036500 ; unknown opcode/data
0x01c01aa0:    .word	0x65000698 ; unknown opcode/data
0x01c01aa4:    bne	$a0, $s6, 0x1c082b4
0x01c01aa8:    lhu	$a1, 0x6500($t8)
0x01c01aac:    .word	0x6303ef00 ; unknown opcode/data
0x01c01ab0:    .word	0x6b04b408 ; unknown opcode/data
0x01c01ab4:    swc2	$12, -0x63bf($s3)
0x01c01ab8:    .word	0xb6072a04 ; unknown opcode/data
0x01c01abc:    .word	0x6a009ea0 ; unknown opcode/data
0x01c01ac0:    .word	0x6a002d04 ; unknown opcode/data
0x01c01ac4:    .word	0xdf40b704 ; unknown opcode/data
0x01c01ac8:    swc2	$0, 0x6a01($at)
0x01c01acc:    .word	0x65006500 ; unknown opcode/data
0x01c01ad0:    sb	$zero, -0x8000($t5)
0x01c01ad4:    lb	$zero, 0x5ac8($t6)
0x01c01ad8:    .word	0xd00563fc ; unknown opcode/data
0x01c01adc:    .word	0xd1066207 ; unknown opcode/data
0x01c01ae0:    lwr	$zero, -0x4ddc($s3)
0x01c01ae4:    lwr	$zero, 0x6704($t9)
0x01c01ae8:    lwr	$a2, -0x4ddd($s4)
0x01c01aec:    .word	0x5c01f400 ; unknown opcode/data
0x01c01af0:    lwr	$v0, 0x612a($s3)
0x01c01af4:    bc3t	0x1c1d2f4
0x01c01af8:    ldc2	$2, -0x1453($s3)
0x01c01afc:    teqi	$s5, 0x1a03
0x01c01b00:    addi	$gp, $s7, 0x6500
0x01c01b04:    .word	0xb41bb21c ; unknown opcode/data
0x01c01b08:    slti	$a0, $t8, -0x659a
0x01c01b0c:    .word	0xde209cc0 ; unknown opcode/data
0x01c01b10:    beq	$at, $a2, 0x1bf7ca4
0x01c01b14:    ldc2	$0, -0x655d($a1)
0x01c01b18:    sdc1	$f31, -0x659c($ra)
0x01c01b1c:    ldc2	$1, 0x6d1f($v1)
0x01c01b20:    ldc2	$2, -0x651b($a3)
0x01c01b24:    .word	0xb7159ac7 ; unknown opcode/data
0x01c01b28:    lwr	$a2, -0x273d($s3)
0x01c01b2c:    ldc2	$4, -0x1454($v1)
0x01c01b30:    .word	0xb5139fc0 ; unknown opcode/data
0x01c01b34:    .word	0x9d60d8c5 ; unknown opcode/data
0x01c01b38:    .word	0x6800d866 ; unknown opcode/data
0x01c01b3c:    ldc2	$2, -0x2300($s0)
0x01c01b40:    .word	0xdf209ce0 ; unknown opcode/data
0x01c01b44:    ldc2	$0, 0x100d($t9)
0x01c01b48:    ldc2	$4, 0x6900($at)
0x01c01b4c:    ldc2	$1, -0x27e0($at)
0x01c01b50:    ldc2	$3, -0x27de($at)
0x01c01b54:    ldc2	$6, -0x27db($at)
0x01c01b58:    teqi	$s5, 0x1a03
0x01c01b5c:    addi	$gp, $s7, 0x6500
0x01c01b60:    .word	0xb4086a00 ; unknown opcode/data
0x01c01b64:    lhu	$a3, -0x23c0($t8)
0x01c01b68:    lbu	$a1, -0x6efa($zero)
0x01c01b6c:    .word	0x6304ef00 ; unknown opcode/data
0x01c01b70:    lb	$zero, 0x5574($t6)
0x01c01b74:    sb	$zero, -0x8000($t5)
0x01c01b78:    lb	$zero, 0x5acc($t6)
0x01c01b7c:    lb	$zero, 0x5ad0($t6)
0x01c01b80:    lb	$zero, 0x5ac8($t6)
0x01c01b84:    .word	0x9eabb604 ; unknown opcode/data
0x01c01b88:    andi	$v0, $s3, 0x33a2
0x01c01b8c:    lwc1	$f1, -0x3b60($v1)
0x01c01b90:    lwc1	$f2, -0x17e0($v0)
0x01c01b94:    sb	$zero, -0x8000($t5)
0x01c01b98:    .word	0xd10863fb ; unknown opcode/data
0x01c01b9c:    .word	0xd007b11e ; unknown opcode/data
0x01c01ba0:    lwr	$at, 0x6209($t3)
0x01c01ba4:    swc2	$12, 0x6a01($k0)
0x01c01ba8:    slti	$t6, $t9, 0x6704
0x01c01bac:    .word	0xec4c9980 ; unknown opcode/data
0x01c01bb0:    .word	0xb51a242b ; unknown opcode/data
0x01c01bb4:    .word	0x6e006c11 ; unknown opcode/data
0x01c01bb8:    j	0x400680c
0x01c01bbc:    lhu	$a0, -0x2dfc($s0)
0x01c01bc0:    .word	0xdfc0b717 ; unknown opcode/data
0x01c01bc4:    .word	0xb21798a6 ; unknown opcode/data
0x01c01bc8:    lwr	$zero, -0x2560($a0)
0x01c01bcc:    ldc2	$3, -0x4dea($t4)
0x01c01bd0:    ldc2	$4, -0x679f($t3)
0x01c01bd4:    .word	0x6b1098e2 ; unknown opcode/data
0x01c01bd8:    lwr	$v1, -0x261b($a2)
0x01c01bdc:    lwr	$a0, -0x2639($a1)
0x01c01be0:    ldc2	$6, -0x1554($t2)
0x01c01be4:    .word	0x72039845 ; unknown opcode/data
0x01c01be8:    .word	0x72046008 ; unknown opcode/data
0x01c01bec:    .word	0xb30f6102 ; unknown opcode/data
0x01c01bf0:    .word	0x68031004 ; unknown opcode/data
0x01c01bf4:    sdc1	$f0, -0x17b4($t0)
0x01c01bf8:    .word	0xb1073300 ; unknown opcode/data
0x01c01bfc:    .word	0xec6d6c07 ; unknown opcode/data
0x01c01c00:    lwr	$v0, -0x267e($t2)
0x01c01c04:    beq	$zero, $at, 0x1c1c408
0x01c01c08:    lhu	$t1, 0x6a02($t8)
0x01c01c0c:    lbu	$a3, -0x6ef8($zero)
0x01c01c10:    .word	0x6305ef00 ; unknown opcode/data
0x01c01c14:    sb	$zero, -0x8000($t5)
0x01c01c18:    bltzall	$s1, 0x1bfc41c
0x01c01c1c:    lb	$zero, 0x5ac8($t6)
0x01c01c20:    lb	$zero, 0x5ad0($t6)
0x01c01c24:    .word	0x0003ffff ; unknown opcode/data
0x01c01c28:    .word	0x00100010 ; unknown opcode/data
0x01c01c2c:    .word	0xd00d63f8 ; unknown opcode/data
0x01c01c30:    .word	0xd10e620f ; unknown opcode/data
0x01c01c34:    lwr	$zero, -0x4ddb($s2)
0x01c01c38:    .word	0x72016b00 ; unknown opcode/data
0x01c01c3c:    .word	0xd3046704 ; unknown opcode/data
0x01c01c40:    .word	0xd306d305 ; unknown opcode/data
0x01c01c44:    .word	0xd308d307 ; unknown opcode/data
0x01c01c48:    .word	0xd30ad309 ; unknown opcode/data
0x01c01c4c:    addi	$a2, $s0, 0x6004
0x01c01c50:    .word	0x60045a04 ; unknown opcode/data
0x01c01c54:    .word	0x1a031033 ; unknown opcode/data
0x01c01c58:    .word	0x040406b6 ; unknown opcode/data
0x01c01c5c:    .word	0x6d01b11c ; unknown opcode/data
0x01c01c60:    .word	0xecac9980 ; unknown opcode/data
0x01c01c64:    .word	0xb51b242b ; unknown opcode/data
0x01c01c68:    .word	0x1a036c11 ; unknown opcode/data
0x01c01c6c:    .word	0x6e000900 ; unknown opcode/data
0x01c01c70:    .word	0xb7166a03 ; unknown opcode/data
0x01c01c74:    lwr	$v0, -0x20c0($a2)
0x01c01c78:    .word	0xddc0b517 ; unknown opcode/data
0x01c01c7c:    .word	0x6b019880 ; unknown opcode/data
0x01c01c80:    ldc2	$3, -0x1595($t4)
0x01c01c84:    swl	$v0, -0x26bc($a3)
0x01c01c88:    lwr	$v0, -0x261a($a2)
0x01c01c8c:    .word	0xb2132602 ; unknown opcode/data
0x01c01c90:    .word	0xb2131001 ; unknown opcode/data
0x01c01c94:    ldc2	$2, -0x4ff2($v0)
0x01c01c98:    teqi	$s5, 0x1a03
0x01c01c9c:    addi	$gp, $s7, 0x6500
0x01c01ca0:    addi	$a0, $t0, -0x6ef8
0x01c01ca4:    .word	0x06e61a03 ; unknown opcode/data
0x01c01ca8:    beq	$zero, $a2, 0x1c02cbc
0x01c01cac:    .word	0xf0106c11 ; unknown opcode/data
0x01c01cb0:    .word	0x1a036d00 ; unknown opcode/data
0x01c01cb4:    .word	0x6e000900 ; unknown opcode/data
0x01c01cb8:    beq	$zero, $at, 0x1c1c4bc
0x01c01cbc:    lhu	$t7, 0x6a02($t8)
0x01c01cc0:    lbu	$t5, -0x6ef2($zero)
0x01c01cc4:    .word	0x6308ef00 ; unknown opcode/data
0x01c01cc8:    lb	$zero, 0x5ac8($t6)
0x01c01ccc:    sb	$zero, -0x8000($t5)
0x01c01cd0:    bltzall	$s1, 0x1bfc4d4
0x01c01cd4:    lb	$zero, 0x5ad0($t6)
0x01c01cd8:    srav	$zero, $at, $zero
0x01c01cdc:    lsa	$zero, $zero, $at, 1
0x01c01ce0:    swc2	$0, -0x4dfe($at)
0x01c01ce4:    .word	0x6500da82 ; unknown opcode/data
0x01c01ce8:    sb	$t4, ($t4)
0x01c01cec:    .word	0x60055c05 ; unknown opcode/data
0x01c01cf0:    .word	0xb2043388 ; unknown opcode/data
0x01c01cf4:    swc2	$0, -0x1d8f($at)
0x01c01cf8:    swc2	$0, -0x63c0($at)
0x01c01cfc:    .word	0x65006a00 ; unknown opcode/data
0x01c01d00:    lb	$zero, 0x5784($t6)
0x01c01d04:    .word	0x6b01b407 ; unknown opcode/data
0x01c01d08:    swc2	$12, -0x63be($s3)
0x01c01d0c:    .word	0xb70622fb ; unknown opcode/data
0x01c01d10:    .word	0x6e00f707 ; unknown opcode/data
0x01c01d14:    .word	0xedcc9fa1 ; unknown opcode/data
0x01c01d18:    swc2	$0, 0x2dfa($at)
0x01c01d1c:    .word	0x65006500 ; unknown opcode/data
0x01c01d20:    sb	$v1, -0x1000($t5)
0x01c01d24:    sb	$at, 0x4000($t5)
0x01c01d28:    .word	0xb407b206 ; unknown opcode/data
0x01c01d2c:    ldc2	$0, 0x6b00($s3)
0x01c01d30:    .word	0x4a08da61 ; unknown opcode/data
0x01c01d34:    .word	0x61faea8a ; unknown opcode/data
0x01c01d38:    .word	0xb204b402 ; unknown opcode/data
0x01c01d3c:    ldc2	$0, -0x17e0($s4)
0x01c01d40:    lb	$zero, 0x5ad4($t6)
0x01c01d44:    lb	$zero, 0x5ba4($t6)
0x01c01d48:    lb	$zero, 0x27c($t6)
0x01c01d4c:    .word	0x6a055c1a ; unknown opcode/data
0x01c01d50:    .word	0xb2056006 ; unknown opcode/data
0x01c01d54:    sc	$s1, 0x338c($s3)
0x01c01d58:    .word	0xdcc1dca0 ; unknown opcode/data
0x01c01d5c:    swc2	$0, 0x6a00($at)
0x01c01d60:    .word	0x65006500 ; unknown opcode/data
0x01c01d64:    lb	$zero, 0x5ad4($t6)
0x01c01d68:    .word	0xd10863fb ; unknown opcode/data
0x01c01d6c:    .word	0x6209d007 ; unknown opcode/data
0x01c01d70:    .word	0xb0096764 ; unknown opcode/data
0x01c01d74:    lwr	$zero, -0x4ef7($v0)
0x01c01d78:    .word	0x67832204 ; unknown opcode/data
0x01c01d7c:    .word	0xd304ea40 ; unknown opcode/data
0x01c01d80:    .word	0x48049304 ; unknown opcode/data
0x01c01d84:    .word	0x61f7e82a ; unknown opcode/data
0x01c01d88:    lbu	$t0, -0x68f7($t0)
0x01c01d8c:    .word	0xef009007 ; unknown opcode/data
0x01c01d90:    .word	0x65006305 ; unknown opcode/data
0x01c01d94:    lb	$zero, 0x5ba4($t6)
0x01c01d98:    lb	$zero, 0x5c3c($t6)
0x01c01d9c:    swc2	$0, -0x4dfe($at)
0x01c01da0:    .word	0x65009a40 ; unknown opcode/data
0x01c01da4:    lb	$zero, 0x598c($t6)
0x01c01da8:    lwc1	$f0, 0x6a00($s2)
0x01c01dac:    .word	0x6b05b22c ; unknown opcode/data
0x01c01db0:    .word	0x604dec4a ; unknown opcode/data
0x01c01db4:    .word	0x611eea83 ; unknown opcode/data
0x01c01db8:    .word	0x6b01b22a ; unknown opcode/data
0x01c01dbc:    .word	0x6047ec4a ; unknown opcode/data
0x01c01dc0:    .word	0x610bea83 ; unknown opcode/data
0x01c01dc4:    swc2	$14, -0x4cd8($gp)
0x01c01dc8:    .word	0xb228233e ; unknown opcode/data
0x01c01dcc:    .word	0x603bec4a ; unknown opcode/data
0x01c01dd0:    .word	0x6e00f010 ; unknown opcode/data
0x01c01dd4:    addiu	$s5, $at, -0x1332
0x01c01dd8:    .word	0xb225103c ; unknown opcode/data
0x01c01ddc:    .word	0xec4a6b03 ; unknown opcode/data
0x01c01de0:    .word	0xb2246036 ; unknown opcode/data
0x01c01de4:    .word	0xec4a6b04 ; unknown opcode/data
0x01c01de8:    .word	0xb2236032 ; unknown opcode/data
0x01c01dec:    .word	0xec4e6b02 ; unknown opcode/data
0x01c01df0:    beq	$at, $t7, 0x1c0aeac
0x01c01df4:    .word	0x6b09b221 ; unknown opcode/data
0x01c01df8:    .word	0x6029ec4a ; unknown opcode/data
0x01c01dfc:    .word	0x610dea83 ; unknown opcode/data
0x01c01e00:    .word	0x6b07b21f ; unknown opcode/data
0x01c01e04:    .word	0x6023ec4a ; unknown opcode/data
0x01c01e08:    .word	0x6b08b21e ; unknown opcode/data
0x01c01e0c:    .word	0x601fec4a ; unknown opcode/data
0x01c01e10:    .word	0x6b06b21d ; unknown opcode/data
0x01c01e14:    addiu	$k1, $zero, -0x13b2
0x01c01e18:    .word	0xb21c101c ; unknown opcode/data
0x01c01e1c:    .word	0xec4a6b0b ; unknown opcode/data
0x01c01e20:    swc2	$3, 0x6016($s4)
0x01c01e24:    .word	0xb21a6105 ; unknown opcode/data
0x01c01e28:    .word	0xec4e6b0a ; unknown opcode/data
0x01c01e2c:    beq	$zero, $s1, 0x1c0ae70
0x01c01e30:    .word	0x6b0cb218 ; unknown opcode/data
0x01c01e34:    .word	0x600bec4a ; unknown opcode/data
0x01c01e38:    .word	0x6b0db217 ; unknown opcode/data
0x01c01e3c:    addiu	$a3, $zero, -0x13b2
0x01c01e40:    swc2	$0, 0x1008($at)
0x01c01e44:    .word	0x6c00dd80 ; unknown opcode/data
0x01c01e48:    swc2	$0, -0x4df8($at)
0x01c01e4c:    swc2	$0, -0x2280($at)
0x01c01e50:    .word	0x6f00dd60 ; unknown opcode/data
0x01c01e54:    swc2	$0, -0x4dfb($at)
0x01c01e58:    .word	0x6500dde0 ; unknown opcode/data
0x01c01e5c:    bltzall	$s1, 0x1bfc660
0x01c01e60:    .word	0x025317c0 ; unknown opcode/data
0x01c01e64:    .word	0x00c65d40 ; unknown opcode/data
0x01c01e68:    .word	0x018cba80 ; unknown opcode/data
0x01c01e6c:    .word	0x04a62f80 ; unknown opcode/data
0x01c01e70:    bltzal	$t2, 0x1c0f798
0x01c01e74:    .word	0x03197500 ; unknown opcode/data
0x01c01e78:    j	0x5317c00
0x01c01e7c:    bltzal	$k1, 0x1c14e80
0x01c01e80:    j	0x10f8aac
0x01c01e84:    bgezl	$s6, 0x1c0d5cc
0x01c01e88:    jal	0x1975000
0x01c01e8c:    j	0xa81b248
0x01c01e90:    jal	0xb826000
0x01c01e94:    beq	$s4, $t8, 0x1bf1698
0x01c01e98:    .word	0x6b00b226 ; unknown opcode/data
0x01c01e9c:    .word	0x6d2663fc ; unknown opcode/data
0x01c01ea0:    .word	0xd0066207 ; unknown opcode/data
0x01c01ea4:    ldc2	$2, -0x259f($s3)
0x01c01ea8:    ldc2	$4, -0x259d($s3)
0x01c01eac:    ldc2	$6, -0x259b($s3)
0x01c01eb0:    ldc2	$8, -0x2599($s3)
0x01c01eb4:    ldc2	$10, -0x2597($s3)
0x01c01eb8:    .word	0xb31fdaa0 ; unknown opcode/data
0x01c01ebc:    .word	0x6e00b21f ; unknown opcode/data
0x01c01ec0:    .word	0x4a04dac0 ; unknown opcode/data
0x01c01ec4:    .word	0x61fbea6a ; unknown opcode/data
0x01c01ec8:    swc2	$3, -0x4de3($s4)
0x01c01ecc:    .word	0x67826001 ; unknown opcode/data
0x01c01ed0:    .word	0x677d6a00 ; unknown opcode/data
0x01c01ed4:    ll	$s0, 0x6800($k0)
0x01c01ed8:    .word	0x06040505 ; unknown opcode/data
0x01c01edc:    tlti	$k1, 0x1a03
0x01c01ee0:    .word	0xb718d005 ; unknown opcode/data
0x01c01ee4:    .word	0x67029f80 ; unknown opcode/data
0x01c01ee8:    .word	0x6003ec43 ; unknown opcode/data
0x01c01eec:    .word	0x075a1a03 ; unknown opcode/data
0x01c01ef0:    .word	0xb5156782 ; unknown opcode/data
0x01c01ef4:    .word	0x9ca09d80 ; unknown opcode/data
0x01c01ef8:    .word	0xb615b214 ; unknown opcode/data
0x01c01efc:    ldc2	$0, 0x6b10($s6)
0x01c01f00:    .word	0x6e119705 ; unknown opcode/data
0x01c01f04:    .word	0xb313ef6d ; unknown opcode/data
0x01c01f08:    ldc2	$23, -0x250d($s6)
0x01c01f0c:    .word	0xb712da60 ; unknown opcode/data
0x01c01f10:    .word	0xb412dca0 ; unknown opcode/data
0x01c01f14:    .word	0xdce9b60b ; unknown opcode/data
0x01c01f18:    swc2	$3, -0x6160($a1)
0x01c01f1c:    .word	0x1a036003 ; unknown opcode/data
0x01c01f20:    .word	0x6790075a ; unknown opcode/data
0x01c01f24:    .word	0xdc00b407 ; unknown opcode/data
0x01c01f28:    lbu	$a2, -0x68f9($zero)
0x01c01f2c:    .word	0x6304ef00 ; unknown opcode/data
0x01c01f30:    lb	$zero, 0x6f18($t6)
0x01c01f34:    lb	$zero, 0x6f18($t6)
0x01c01f38:    lb	$zero, 0x6ed8($t6)
0x01c01f3c:    beq	$s4, $t8, 0x1bf1740
0x01c01f40:    lb	$zero, 0x598c($t6)
0x01c01f44:    lb	$zero, 0x5574($t6)
0x01c01f48:    sb	$zero, ($t5)
0x01c01f4c:    movt	$zero, $a1, $fcc1
0x01c01f50:    .word	0x00a50000 ; unknown opcode/data
0x01c01f54:    lb	$zero, ($zero)
0x01c01f58:    sb	$zero, -0x1000($t5)
0x01c01f5c:    .word	0x050563fc ; unknown opcode/data
0x01c01f60:    .word	0x6207d006 ; unknown opcode/data
0x01c01f64:    tlti	$k1, 0x1a03
0x01c01f68:    .word	0x67020604 ; unknown opcode/data
0x01c01f6c:    lwr	$zero, -0x4dee($s2)
0x01c01f70:    .word	0x601bea0a ; unknown opcode/data
0x01c01f74:    .word	0x6003ea03 ; unknown opcode/data
0x01c01f78:    .word	0x075a1a03 ; unknown opcode/data
0x01c01f7c:    .word	0xb50f6790 ; unknown opcode/data
0x01c01f80:    .word	0x9fa09de0 ; unknown opcode/data
0x01c01f84:    .word	0xb20fb30e ; unknown opcode/data
0x01c01f88:    ldc2	$0, 0x6e0f($k0)
0x01c01f8c:    .word	0x6c109205 ; unknown opcode/data
0x01c01f90:    .word	0xb60deacc ; unknown opcode/data
0x01c01f94:    ldc2	$19, -0x1573($k0)
0x01c01f98:    .word	0xb407dbc0 ; unknown opcode/data
0x01c01f9c:    .word	0x9c60dfa0 ; unknown opcode/data
0x01c01fa0:    .word	0x6003e863 ; unknown opcode/data
0x01c01fa4:    .word	0x075a1a03 ; unknown opcode/data
0x01c01fa8:    lhu	$a3, 0x6790($t8)
0x01c01fac:    .word	0xef009006 ; unknown opcode/data
0x01c01fb0:    .word	0x65006304 ; unknown opcode/data
0x01c01fb4:    lb	$zero, 0x598c($t6)
0x01c01fb8:    lb	$zero, 0x5574($t6)
0x01c01fbc:    sb	$zero, ($t5)
0x01c01fc0:    movt	$zero, $a1, $fcc1
0x01c01fc4:    .word	0x00a50000 ; unknown opcode/data
0x01c01fc8:    swc2	$12, 0x6aff($s4)
0x01c01fcc:    .word	0xb409b308 ; unknown opcode/data
0x01c01fd0:    swc2	$0, 0x2a02($at)
0x01c01fd4:    .word	0xb208db82 ; unknown opcode/data
0x01c01fd8:    .word	0x9fa09ae0 ; unknown opcode/data
0x01c01fdc:    ldc2	$0, -0x49f9($fp)
0x01c01fe0:    .word	0xb407db81 ; unknown opcode/data
0x01c01fe4:    swc2	$0, -0x2480($at)
0x01c01fe8:    .word	0x6500dfa0 ; unknown opcode/data
0x01c01fec:    sb	$zero, ($t5)
0x01c01ff0:    mfc0	$zero, $zero, 0
0x01c01ff4:    lb	$zero, 0x5574($t6)
0x01c01ff8:    movt	$zero, $a1, $fcc1
0x01c01ffc:    .word	0x00a50000 ; unknown opcode/data
0x01c02000:    .word	0x5c0b63fd ; unknown opcode/data
0x01c02004:    .word	0x67a46205 ; unknown opcode/data
0x01c02008:    jal	0x1180a4
0x01c0200c:    swc1	$f21, 0x36a4($a2)
0x01c02010:    swc1	$f9, -0x72a0($v1)
0x01c02014:    .word	0x6500ea00 ; unknown opcode/data
0x01c02018:    divu	$zero, $zero, $s7
0x01c0201c:    addu	$zero, $at, $a1
0x01c02020:    .word	0x002d0029 ; unknown opcode/data
0x01c02024:    tgeu	$at, $s5
0x01c02028:    .word	0x003d0039 ; unknown opcode/data
0x01c0202c:    .word	0xb2100041 ; unknown opcode/data
0x01c02030:    .word	0xf010101a ; unknown opcode/data
0x01c02034:    beq	$zero, $s7, 0x1c1c838
0x01c02038:    beq	$zero, $s5, 0x1bee874
0x01c0203c:    beq	$zero, $s3, 0x1bee878
0x01c02040:    beq	$zero, $s1, 0x1bee87c
0x01c02044:    beq	$zero, $t7, 0x1bee880
0x01c02048:    beq	$zero, $t5, 0x1bee884
0x01c0204c:    beq	$zero, $t3, 0x1bee888
0x01c02050:    beq	$zero, $t1, 0x1bee88c
0x01c02054:    beq	$zero, $a3, 0x1bee890
0x01c02058:    beq	$zero, $a1, 0x1bee894
0x01c0205c:    .word	0x1a03b40e ; unknown opcode/data
0x01c02060:    .word	0x65000683 ; unknown opcode/data
0x01c02064:    lhu	$a1, 0x6a00($t8)
0x01c02068:    .word	0x6303ef00 ; unknown opcode/data
0x01c0206c:    .word	0x00c65d40 ; unknown opcode/data
0x01c02070:    .word	0x018cba80 ; unknown opcode/data
0x01c02074:    .word	0x025317c0 ; unknown opcode/data
0x01c02078:    .word	0x03197500 ; unknown opcode/data
0x01c0207c:    .word	0x04a62f80 ; unknown opcode/data
0x01c02080:    bltzall	$s1, 0x1bfc884
0x01c02084:    j	0x5317c00
0x01c02088:    jal	0x1975000
0x01c0208c:    jal	0xb826000
0x01c02090:    beq	$s4, $t8, 0x1bf1894
0x01c02094:    lb	$zero, 0x57b4($t6)
0x01c02098:    .word	0xb30563fd ; unknown opcode/data
0x01c0209c:    sc	$t1, 0x6205($gp)
0x01c020a0:    j	0x680c
0x01c020a4:    lhu	$a1, -0x5d80($t8)
0x01c020a8:    .word	0x6303ef00 ; unknown opcode/data
0x01c020ac:    lb	$zero, 0x6ed8($t6)
0x01c020b0:    .word	0x63fdb31f ; unknown opcode/data
0x01c020b4:    .word	0x6205ec6a ; unknown opcode/data
0x01c020b8:    .word	0x6a0567a4 ; unknown opcode/data
0x01c020bc:    swc2	$3, 0x6033($gp)
0x01c020c0:    .word	0xb31c6116 ; unknown opcode/data
0x01c020c4:    .word	0xec6a6a02 ; unknown opcode/data
0x01c020c8:    swc2	$3, 0x602d($gp)
0x01c020cc:    .word	0xf0106108 ; unknown opcode/data
0x01c020d0:    .word	0x6a007400 ; unknown opcode/data
0x01c020d4:    .word	0xb3186027 ; unknown opcode/data
0x01c020d8:    swc2	$14, 0x6a01($gp)
0x01c020dc:    .word	0xb317101d ; unknown opcode/data
0x01c020e0:    swc2	$14, 0x6a03($gp)
0x01c020e4:    .word	0xb316231f ; unknown opcode/data
0x01c020e8:    swc2	$14, 0x6a04($gp)
0x01c020ec:    .word	0xb3151015 ; unknown opcode/data
0x01c020f0:    .word	0xec6a6a08 ; unknown opcode/data
0x01c020f4:    swc2	$3, 0x6017($gp)
0x01c020f8:    .word	0xb4136108 ; unknown opcode/data
0x01c020fc:    .word	0xecae6a06 ; unknown opcode/data
0x01c02100:    .word	0xb3122411 ; unknown opcode/data
0x01c02104:    swc2	$14, 0x6a07($sp)
0x01c02108:    .word	0xb6111007 ; unknown opcode/data
0x01c0210c:    .word	0xee8e6a09 ; unknown opcode/data
0x01c02110:    .word	0xb3102609 ; unknown opcode/data
0x01c02114:    swc2	$14, 0x6a0a($gp)
0x01c02118:    .word	0xb40f2305 ; unknown opcode/data
0x01c0211c:    bgezl	$s4, 0x1c0892c
0x01c02120:    .word	0x6a006500 ; unknown opcode/data
0x01c02124:    .word	0xef009705 ; unknown opcode/data
0x01c02128:    .word	0x65006303 ; unknown opcode/data
0x01c0212c:    .word	0x04a62f80 ; unknown opcode/data
0x01c02130:    .word	0x018cba80 ; unknown opcode/data
0x01c02134:    .word	0x00c65d40 ; unknown opcode/data
0x01c02138:    .word	0x025317c0 ; unknown opcode/data
0x01c0213c:    .word	0x03197500 ; unknown opcode/data
0x01c02140:    jal	0x1975000
0x01c02144:    bltzall	$s1, 0x1bfc948
0x01c02148:    j	0x5317c00
0x01c0214c:    jal	0xb826000
0x01c02150:    beq	$s4, $t8, 0x1bf1954
0x01c02154:    lb	$zero, 0x57dc($t6)
0x01c02158:    .word	0xd00763fb ; unknown opcode/data
0x01c0215c:    .word	0xd1086209 ; unknown opcode/data
0x01c02160:    .word	0x9ea0b636 ; unknown opcode/data
0x01c02164:    .word	0x9d606704 ; unknown opcode/data
0x01c02168:    .word	0xb435d304 ; unknown opcode/data
0x01c0216c:    .word	0x9c756a0f ; unknown opcode/data
0x01c02170:    .word	0x5b0eeb4c ; unknown opcode/data
0x01c02174:    .word	0x60046a00 ; unknown opcode/data
0x01c02178:    andi	$t0, $t3, 0xb232
0x01c0217c:    .word	0x9f40e23d ; unknown opcode/data
0x01c02180:    .word	0x6907b331 ; unknown opcode/data
0x01c02184:    .word	0x6037e86a ; unknown opcode/data
0x01c02188:    .word	0x611aeb03 ; unknown opcode/data
0x01c0218c:    .word	0x6903b32f ; unknown opcode/data
0x01c02190:    .word	0x6031e86a ; unknown opcode/data
0x01c02194:    .word	0x6108eb03 ; unknown opcode/data
0x01c02198:    .word	0x6901b42d ; unknown opcode/data
0x01c0219c:    addiu	$t3, $at, -0x13f2
0x01c021a0:    .word	0x6902b32c ; unknown opcode/data
0x01c021a4:    beq	$at, $a1, 0x1bfcde0
0x01c021a8:    .word	0x6905b32b ; unknown opcode/data
0x01c021ac:    addi	$v1, $t9, -0x14f2
0x01c021b0:    .word	0x6906b52a ; unknown opcode/data
0x01c021b4:    addiu	$ra, $t0, -0x12f2
0x01c021b8:    .word	0x6904b329 ; unknown opcode/data
0x01c021bc:    beq	$zero, $t9, 0x1bfcdf8
0x01c021c0:    .word	0x690ab328 ; unknown opcode/data
0x01c021c4:    .word	0x6017e86a ; unknown opcode/data
0x01c021c8:    .word	0x6108eb03 ; unknown opcode/data
0x01c021cc:    .word	0x6908b626 ; unknown opcode/data
0x01c021d0:    addiu	$s1, $s0, -0x11f2
0x01c021d4:    .word	0x6909b325 ; unknown opcode/data
0x01c021d8:    beq	$zero, $t3, 0x1bfce14
0x01c021dc:    .word	0x690cb724 ; unknown opcode/data
0x01c021e0:    addiu	$t1, $t8, -0x10f2
0x01c021e4:    .word	0x690db423 ; unknown opcode/data
0x01c021e8:    addiu	$a1, $zero, -0x13f2
0x01c021ec:    .word	0x690bb322 ; unknown opcode/data
0x01c021f0:    addi	$at, $t8, -0x14f2
0x01c021f4:    .word	0xb3156900 ; unknown opcode/data
0x01c021f8:    .word	0x6108eb43 ; unknown opcode/data
0x01c021fc:    .word	0x6006eb03 ; unknown opcode/data
0x01c02200:    .word	0x6d026c01 ; unknown opcode/data
0x01c02204:    jal	0x6fc680c
0x01c02208:    lbu	$a1, -0x2dfb($s0)
0x01c0220c:    ldc2	$21, -0x4cf4($t9)
0x01c02210:    swc2	$3, -0x4cf2($k0)
0x01c02214:    swc2	$3, 0x6008($t8)
0x01c02218:    .word	0x6c016106 ; unknown opcode/data
0x01c0221c:    .word	0x1a036d00 ; unknown opcode/data
0x01c02220:    .word	0xd2050dbf ; unknown opcode/data
0x01c02224:    .word	0xb5059205 ; unknown opcode/data
0x01c02228:    .word	0x9d009104 ; unknown opcode/data
0x01c0222c:    lhu	$t1, -0x27e0($t8)
0x01c02230:    lbu	$a3, -0x6ef8($zero)
0x01c02234:    .word	0x6305ef00 ; unknown opcode/data
0x01c02238:    lb	$zero, 0x5574($t6)
0x01c0223c:    sb	$zero, ($t5)
0x01c02240:    lb	$zero, 0x5884($t6)
0x01c02244:    bltzal	$k1, 0x1c15248
0x01c02248:    .word	0x04a62f80 ; unknown opcode/data
0x01c0224c:    .word	0x025317c0 ; unknown opcode/data
0x01c02250:    .word	0x03197500 ; unknown opcode/data
0x01c02254:    bltzall	$s1, 0x1bfca58
0x01c02258:    bgezl	$s6, 0x1c0d9a0
0x01c0225c:    bltzal	$t2, 0x1c0fb84
0x01c02260:    j	0xa81b248
0x01c02264:    j	0x10f8aac
0x01c02268:    j	0x5317c00
0x01c0226c:    jal	0xb826000
0x01c02270:    beq	$s4, $t8, 0x1bf1a74
0x01c02274:    jal	0x1975000
0x01c02278:    .word	0x620b63fa ; unknown opcode/data
0x01c0227c:    .word	0xd009d10a ; unknown opcode/data
0x01c02280:    .word	0x6c0ab25a ; unknown opcode/data
0x01c02284:    .word	0x4cff1001 ; unknown opcode/data
0x01c02288:    slti	$v0, $t8, -0x65a0
0x01c0228c:    sltiu	$k1, $a3, 0x4afc
0x01c02290:    j	0x680c
0x01c02294:    .word	0xb4566500 ; unknown opcode/data
0x01c02298:    .word	0x6101ec43 ; unknown opcode/data
0x01c0229c:    .word	0x6782b255 ; unknown opcode/data
0x01c022a0:    .word	0x1a030505 ; unknown opcode/data
0x01c022a4:    .word	0x0604076a ; unknown opcode/data
0x01c022a8:    .word	0x6702b153 ; unknown opcode/data
0x01c022ac:    swc2	$14, -0x66c0($s0)
0x01c022b0:    addi	$s4, $s0, -0xf80
0x01c022b4:    bltzal	$s3, 0x1c08ac4
0x01c022b8:    .word	0xf0806790 ; unknown opcode/data
0x01c022bc:    lwr	$zero, 0x220f($t5)
0x01c022c0:    swc2	$3, -0x4db2($s5)
0x01c022c4:    swc2	$3, 0x6106($s0)
0x01c022c8:    .word	0x6c006004 ; unknown opcode/data
0x01c022cc:    jal	0x6fc680c
0x01c022d0:    .word	0xb6496d02 ; unknown opcode/data
0x01c022d4:    swc2	$3, -0x61a0($v1)
0x01c022d8:    .word	0xb4496103 ; unknown opcode/data
0x01c022dc:    beq	$at, $t8, 0x1c1cae0
0x01c022e0:    .word	0x6900b247 ; unknown opcode/data
0x01c022e4:    .word	0x4a049ae0 ; unknown opcode/data
0x01c022e8:    .word	0x6103e8e3 ; unknown opcode/data
0x01c022ec:    .word	0x71064901 ; unknown opcode/data
0x01c022f0:    .word	0xb44361f9 ; unknown opcode/data
0x01c022f4:    swc1	$f21, 0x3628($a2)
0x01c022f8:    swc2	$3, -0x62c0($s3)
0x01c022fc:    .word	0x4141605f ; unknown opcode/data
0x01c02300:    swc1	$f17, 0x3748($gp)
0x01c02304:    .word	0x9ca0100c ; unknown opcode/data
0x01c02308:    .word	0xed634c04 ; unknown opcode/data
0x01c0230c:    swc2	$14, 0x6107($sp)
0x01c02310:    .word	0x428f2b08 ; unknown opcode/data
0x01c02314:    .word	0x6b01ec2e ; unknown opcode/data
0x01c02318:    beq	$zero, $a0, 0x1c0d32c
0x01c0231c:    .word	0x5a064a01 ; unknown opcode/data
0x01c02320:    .word	0x6b0061f2 ; unknown opcode/data
0x01c02324:    swc2	$2, 0x4aff($t2)
0x01c02328:    addi	$t0, $k0, 0x6101
0x01c0232c:    .word	0xb3343548 ; unknown opcode/data
0x01c02330:    beq	$zero, $t1, 0x1bfb8e8
0x01c02334:    .word	0xd2069b80 ; unknown opcode/data
0x01c02338:    .word	0x07d71a03 ; unknown opcode/data
0x01c0233c:    lbu	$a2, -0x2cf9($s0)
0x01c02340:    .word	0x4aff9307 ; unknown opcode/data
0x01c02344:    swc2	$2, 0x4bfc($s1)
0x01c02348:    .word	0x5a066139 ; unknown opcode/data
0x01c0234c:    beq	$at, $s6, 0x1c1ab1c
0x01c02350:    madd.s	$f16, $f0, $f19, $f4
0x01c02354:    .word	0x6103eb23 ; unknown opcode/data
0x01c02358:    .word	0x72064a01 ; unknown opcode/data
0x01c0235c:    .word	0xb42861f9 ; unknown opcode/data
0x01c02360:    swc1	$f29, 0x3348($v1)
0x01c02364:    .word	0x67229fc0 ; unknown opcode/data
0x01c02368:    .word	0x6028ee03 ; unknown opcode/data
0x01c0236c:    ori	$t0, $t3, 0x4261
0x01c02370:    beq	$zero, $t4, 0x1bfb9b8
0x01c02374:    madd.s	$f18, $f0, $f19, $f4
0x01c02378:    .word	0x6107ed03 ; unknown opcode/data
0x01c0237c:    sltiu	$t0, $t0, -0x12f2
0x01c02380:    .word	0xee4e43cf ; unknown opcode/data
0x01c02384:    sltiu	$a0, $s0, 0x6c01
0x01c02388:    .word	0x4b011004 ; unknown opcode/data
0x01c0238c:    .word	0x61f25b06 ; unknown opcode/data
0x01c02390:    .word	0x4bff6c00 ; unknown opcode/data
0x01c02394:    .word	0x6101ea62 ; unknown opcode/data
0x01c02398:    andi	$t0, $s2, 0x2411
0x01c0239c:    sc	$t1, -0x4be8($s4)
0x01c023a0:    lwr	$zero, 0x1009($s4)
0x01c023a4:    .word	0x1a03d206 ; unknown opcode/data
0x01c023a8:    .word	0xd30707d7 ; unknown opcode/data
0x01c023ac:    lbu	$a3, -0x6dfa($t8)
0x01c023b0:    .word	0x4a044901 ; unknown opcode/data
0x01c023b4:    .word	0x6102eb22 ; unknown opcode/data
0x01c023b8:    .word	0x61f35906 ; unknown opcode/data
0x01c023bc:    .word	0x07d71a03 ; unknown opcode/data
0x01c023c0:    .word	0xb70d6790 ; unknown opcode/data
0x01c023c4:    .word	0xb20d9f20 ; unknown opcode/data
0x01c023c8:    .word	0x6006ea23 ; unknown opcode/data
0x01c023cc:    .word	0x6104ea03 ; unknown opcode/data
0x01c023d0:    .word	0x1a036c00 ; unknown opcode/data
0x01c023d4:    .word	0x67a40dbf ; unknown opcode/data
0x01c023d8:    ldc2	$0, -0x4cf9($t8)
0x01c023dc:    lbu	$t2, -0x68f5($t0)
0x01c023e0:    .word	0xef009009 ; unknown opcode/data
0x01c023e4:    .word	0x65006306 ; unknown opcode/data
0x01c023e8:    lb	$zero, 0x6f40($t6)
0x01c023ec:    .word	0x018cba80 ; unknown opcode/data
0x01c023f0:    .word	0x025317c0 ; unknown opcode/data
0x01c023f4:    lb	$zero, 0x598c($t6)
0x01c023f8:    bltzall	$s1, 0x1bfcbfc
0x01c023fc:    lb	$zero, 0x586c($t6)
0x01c02400:    .word	0xd00763fb ; unknown opcode/data
0x01c02404:    .word	0xd1086209 ; unknown opcode/data
0x01c02408:    lwr	$zero, -0x4ceb($k0)
0x01c0240c:    lwr	$zero, 0x6704($s1)
0x01c02410:    .word	0x6785b214 ; unknown opcode/data
0x01c02414:    .word	0x6001eaa3 ; unknown opcode/data
0x01c02418:    .word	0x1a036782 ; unknown opcode/data
0x01c0241c:    ldc1	$f4, 0x82c($s0)
0x01c02420:    sc	$t5, -0x4cef($v1)
0x01c02424:    .word	0xb611a380 ; unknown opcode/data
0x01c02428:    swc1	$f17, 0x3588($s5)
0x01c0242c:    madd.s	$f19, $f31, $f19, $f31
0x01c02430:    ori	$t0, $k0, 0xdce0
0x01c02434:    .word	0x9ca0e6f1 ; unknown opcode/data
0x01c02438:    bc3t	0x1c1005c
0x01c0243c:    ll	$zero, -0x2360($k0)
0x01c02440:    .word	0xb20b9604 ; unknown opcode/data
0x01c02444:    .word	0x1a03e2e1 ; unknown opcode/data
0x01c02448:    ldc2	$0, 0x89e($a2)
0x01c0244c:    .word	0x9d80b504 ; unknown opcode/data
0x01c02450:    lhu	$t1, -0x23e0($t8)
0x01c02454:    lbu	$a3, -0x6ef8($zero)
0x01c02458:    .word	0x6305ef00 ; unknown opcode/data
0x01c0245c:    lb	$zero, 0x5574($t6)
0x01c02460:    beq	$s4, $t8, 0x1bf1c64
0x01c02464:    lb	$zero, 0x6ed8($t6)
0x01c02468:    lb	$zero, 0x6f18($t6)
0x01c0246c:    lb	$zero, 0x5ba4($t6)
0x01c02470:    .word	0x6c0263fd ; unknown opcode/data
0x01c02474:    .word	0x6d02f705 ; unknown opcode/data
0x01c02478:    .word	0x1a036205 ; unknown opcode/data
0x01c0247c:    .word	0xd0040682 ; unknown opcode/data
0x01c02480:    synci	0x1a03($s3)
0x01c02484:    .word	0xb30c6c01 ; unknown opcode/data
0x01c02488:    .word	0x68019b40 ; unknown opcode/data
0x01c0248c:    addi	$t5, $s0, -0x15f4
0x01c02490:    .word	0xf080b60a ; unknown opcode/data
0x01c02494:    .word	0xb40a9ef8 ; unknown opcode/data
0x01c02498:    .word	0x1a039ebe ; unknown opcode/data
0x01c0249c:    .word	0xeced066c ; unknown opcode/data
0x01c024a0:    .word	0x9d80b508 ; unknown opcode/data
0x01c024a4:    .word	0x066d1a03 ; unknown opcode/data
0x01c024a8:    lhu	$a1, -0x3bfa($t8)
0x01c024ac:    .word	0xef009004 ; unknown opcode/data
0x01c024b0:    .word	0x65006303 ; unknown opcode/data
0x01c024b4:    lb	$zero, 0xc8($t6)
0x01c024b8:    sb	$zero, 0x5a10($t6)
0x01c024bc:    lb	$zero, ($zero)
0x01c024c0:    lb	$zero, 0x5ab0($t6)
0x01c024c4:    .word	0xd00463fd ; unknown opcode/data
0x01c024c8:    .word	0x480768ff ; unknown opcode/data
0x01c024cc:    .word	0x620567b0 ; unknown opcode/data
0x01c024d0:    bltz	$s4, 0x1c08ce0
0x01c024d4:    .word	0x6e006c02 ; unknown opcode/data
0x01c024d8:    ldc2	$0, -0x4df7($s6)
0x01c024dc:    .word	0xb70ab209 ; unknown opcode/data
0x01c024e0:    .word	0xb40bb50a ; unknown opcode/data
0x01c024e4:    .word	0xdca06b01 ; unknown opcode/data
0x01c024e8:    .word	0x67b0dfc0 ; unknown opcode/data
0x01c024ec:    .word	0x1a03da66 ; unknown opcode/data
0x01c024f0:    .word	0x6c020681 ; unknown opcode/data
0x01c024f4:    lbu	$a0, -0x68fb($zero)
0x01c024f8:    .word	0x6303ef00 ; unknown opcode/data
0x01c024fc:    lb	$zero, 0x5c40($t6)
0x01c02500:    sb	$zero, 0x2000($t5)
0x01c02504:    lb	$zero, 0x5c44($t6)
0x01c02508:    lb	$zero, 0x2511($t6)
0x01c0250c:    lb	$zero, 0x5c3c($t6)
0x01c02510:    .word	0x620563fd ; unknown opcode/data
0x01c02514:    .word	0x9e40b609 ; unknown opcode/data
0x01c02518:    .word	0xb3099aa0 ; unknown opcode/data
0x01c0251c:    lwr	$at, 0x6e00($gp)
0x01c02520:    ldc2	$0, -0x48f8($fp)
0x01c02524:    ldc2	$0, -0x60a0($s5)
0x01c02528:    .word	0x1a03e393 ; unknown opcode/data
0x01c0252c:    .word	0x67a6066b ; unknown opcode/data
0x01c02530:    .word	0xef009705 ; unknown opcode/data
0x01c02534:    .word	0x65006303 ; unknown opcode/data
0x01c02538:    lb	$zero, 0x5574($t6)
0x01c0253c:    sb	$zero, 0x2000($t5)
0x01c02540:    lb	$zero, 0x5c44($t6)
0x01c02544:    swc2	$12, 0x6aff($s4)
0x01c02548:    addi	$a0, $s0, -0x4cfa
0x01c0254c:    .word	0x6c409b45 ; unknown opcode/data
0x01c02550:    beq	$zero, $a0, 0x1bfcf88
0x01c02554:    .word	0x6e419b45 ; unknown opcode/data
0x01c02558:    swc2	$12, -0x1235($s5)
0x01c0255c:    ldc2	$5, -0x17e0($k0)
0x01c02560:    sb	$v0, 0x4000($t5)
0x01c02564:    swc2	$12, 0x6aff($s4)
0x01c02568:    addi	$a0, $s0, -0x4cfa
0x01c0256c:    .word	0x6c209b45 ; unknown opcode/data
0x01c02570:    beq	$zero, $a0, 0x1bfcfa8
0x01c02574:    .word	0x6e219b45 ; unknown opcode/data
0x01c02578:    swc2	$12, -0x1235($s5)
0x01c0257c:    ldc2	$5, -0x17e0($k0)
0x01c02580:    sb	$v0, 0x4000($t5)
0x01c02584:    .word	0xd10863fb ; unknown opcode/data
0x01c02588:    .word	0xb310b70f ; unknown opcode/data
0x01c0258c:    .word	0x6a01b110 ; unknown opcode/data
0x01c02590:    .word	0x6209d007 ; unknown opcode/data
0x01c02594:    ldc2	$0, -0x12b5($t4)
0x01c02598:    ldc2	$2, -0x4ef2($sp)
0x01c0259c:    .word	0xdfaddfa2 ; unknown opcode/data
0x01c025a0:    .word	0x670499d2 ; unknown opcode/data
0x01c025a4:    .word	0x6c016d00 ; unknown opcode/data
0x01c025a8:    jal	0x3ac680c
0x01c025ac:    lhu	$a0, -0x29fc($zero)
0x01c025b0:    ldc2	$18, -0x1573($t2)
0x01c025b4:    .word	0xb2089861 ; unknown opcode/data
0x01c025b8:    lhu	$t1, -0x25a0($t8)
0x01c025bc:    lbu	$a3, -0x6ef8($zero)
0x01c025c0:    .word	0x6305ef00 ; unknown opcode/data
0x01c025c4:    sb	$zero, 0x3000($t5)
0x01c025c8:    sb	$v0, 0x4000($t5)
0x01c025cc:    lb	$zero, 0x5ab8($t6)
0x01c025d0:    sb	$zero, -0x1000($t5)
0x01c025d4:    lb	$zero, 0x598c($t6)
0x01c025d8:    .word	0x6a01b404 ; unknown opcode/data
0x01c025dc:    swc2	$12, -0x63a0($s3)
0x01c025e0:    swc2	$0, 0x2afb($at)
0x01c025e4:    .word	0x65006500 ; unknown opcode/data
0x01c025e8:    sb	$v0, 0x500c($t5)
0x01c025ec:    .word	0x6a08b404 ; unknown opcode/data
0x01c025f0:    swc2	$12, -0x63a0($s3)
0x01c025f4:    swc2	$0, 0x22fb($at)
0x01c025f8:    .word	0x65006500 ; unknown opcode/data
0x01c025fc:    sb	$v0, 0x500c($t5)
0x01c02600:    .word	0xee4c6aff ; unknown opcode/data
0x01c02604:    addi	$t0, $s0, -0x1514
0x01c02608:    .word	0x6b02b70e ; unknown opcode/data
0x01c0260c:    .word	0xb30edf60 ; unknown opcode/data
0x01c02610:    lwr	$zero, 0x6a02($ra)
0x01c02614:    addi	$k1, $s7, -0x1514
0x01c02618:    lwr	$zero, -0x4df5($s7)
0x01c0261c:    swc2	$12, 0x6a04($s7)
0x01c02620:    beq	$zero, $t1, 0x1c0d210
0x01c02624:    sb	$zero, -0x1bb3($k1)
0x01c02628:    .word	0x6fff2603 ; unknown opcode/data
0x01c0262c:    swc2	$13, 0x4f01($ra)
0x01c02630:    .word	0x4a01b706 ; unknown opcode/data
0x01c02634:    swc2	$3, -0x20a0($s5)
0x01c02638:    swc2	$0, 0x61f5($at)
0x01c0263c:    .word	0x65006a01 ; unknown opcode/data
0x01c02640:    sb	$v0, 0x5018($t5)
0x01c02644:    sb	$v0, 0x500c($t5)
0x01c02648:    sb	$v0, 0x5008($t5)
0x01c0264c:    .word	0xd10863fb ; unknown opcode/data
0x01c02650:    .word	0x6724d007 ; unknown opcode/data
0x01c02654:    .word	0xb4216209 ; unknown opcode/data
0x01c02658:    .word	0x6aff9c80 ; unknown opcode/data
0x01c0265c:    .word	0x6b1ff7ff ; unknown opcode/data
0x01c02660:    swc2	$12, 0x741c($t2)
0x01c02664:    swc2	$12, 0x6705($s6)
0x01c02668:    .word	0x6002ebec ; unknown opcode/data
0x01c0266c:    .word	0x6104742c ; unknown opcode/data
0x01c02670:    sh	$zero, -0x49e5($s5)
0x01c02674:    addiu	$t2, $t1, -0x12d2
0x01c02678:    .word	0x1a03d205 ; unknown opcode/data
0x01c0267c:    .word	0xd3040976 ; unknown opcode/data
0x01c02680:    lbu	$a1, -0x6cfc($s0)
0x01c02684:    .word	0xb717230b ; unknown opcode/data
0x01c02688:    .word	0x9f80b517 ; unknown opcode/data
0x01c0268c:    .word	0xecac3360 ; unknown opcode/data
0x01c02690:    .word	0xdf60eb8d ; unknown opcode/data
0x01c02694:    j	0x5d8680c
0x01c02698:    lbu	$a1, -0x2dfb($s0)
0x01c0269c:    andi	$zero, $zero, 0x2a05
0x01c026a0:    swc2	$13, -0x4dee($at)
0x01c026a4:    beq	$zero, $s2, 0x1bf8ea8
0x01c026a8:    .word	0x61037201 ; unknown opcode/data
0x01c026ac:    .word	0xb2103120 ; unknown opcode/data
0x01c026b0:    msub	$ac2, $s0, $v0
0x01c026b4:    .word	0xb20f6106 ; unknown opcode/data
0x01c026b8:    .word	0xb60c3120 ; unknown opcode/data
0x01c026bc:    .word	0xde20e94d ; unknown opcode/data
0x01c026c0:    .word	0xb70d1005 ; unknown opcode/data
0x01c026c4:    andi	$zero, $t1, 0xb309
0x01c026c8:    ldc2	$0, -0x10d4($ra)
0x01c026cc:    lbu	$t0, -0x68f7($t0)
0x01c026d0:    .word	0xef009007 ; unknown opcode/data
0x01c026d4:    .word	0x65006305 ; unknown opcode/data
0x01c026d8:    lb	$zero, 0x6f44($t6)
0x01c026dc:    lb	$zero, 0x5994($t6)
0x01c026e0:    sb	$v0, 0x5004($t5)
0x01c026e4:    .word	0xfffe00ff ; unknown opcode/data
0x01c026e8:    sb	$v0, 0x5000($t5)
0x01c026ec:    sll	$zero, $at, 0
0x01c026f0:    sll	$zero, $v1, 0
0x01c026f4:    sll	$ra, $t7, 0x1c
0x01c026f8:    .word	0xd00563fc ; unknown opcode/data
0x01c026fc:    .word	0x6207b016 ; unknown opcode/data
0x01c02700:    .word	0xb716d106 ; unknown opcode/data
0x01c02704:    .word	0x672498c0 ; unknown opcode/data
0x01c02708:    .word	0xedcbeeec ; unknown opcode/data
0x01c0270c:    sdc1	$f0, -0x1233($fp)
0x01c02710:    .word	0x1a0334a2 ; unknown opcode/data
0x01c02714:    andi	$a0, $a0, 0x976
0x01c02718:    .word	0x6b01b211 ; unknown opcode/data
0x01c0271c:    j	0x5d8680c
0x01c02720:    .word	0x6c05da60 ; unknown opcode/data
0x01c02724:    .word	0x67d067b1 ; unknown opcode/data
0x01c02728:    j	0x64c680c
0x01c0272c:    .word	0x1a036f01 ; unknown opcode/data
0x01c02730:    .word	0x65000976 ; unknown opcode/data
0x01c02734:    .word	0x6908b20b ; unknown opcode/data
0x01c02738:    swc2	$12, -0x65a0($t3)
0x01c0273c:    .word	0x1a0329fb ; unknown opcode/data
0x01c02740:    .word	0x65000976 ; unknown opcode/data
0x01c02744:    lhu	$a3, -0x4bf8($t8)
0x01c02748:    lbu	$a2, -0x63c0($t0)
0x01c0274c:    .word	0xef009005 ; unknown opcode/data
0x01c02750:    .word	0x65006304 ; unknown opcode/data
0x01c02754:    sb	$v0, 0x5014($t5)
0x01c02758:    sll	$zero, $at, 0
0x01c0275c:    sb	$v0, 0x5018($t5)
0x01c02760:    sb	$v0, 0x500c($t5)
0x01c02764:    sb	$v0, 0x5010($t5)
0x01c02768:    .word	0xd00463fd ; unknown opcode/data
0x01c0276c:    .word	0xb4176704 ; unknown opcode/data
0x01c02770:    .word	0x1a036205 ; unknown opcode/data
0x01c02774:    .word	0x9c400976 ; unknown opcode/data
0x01c02778:    .word	0x6b03b215 ; unknown opcode/data
0x01c0277c:    j	0x5d8680c
0x01c02780:    .word	0x6c9fda60 ; unknown opcode/data
0x01c02784:    .word	0x6e0067b0 ; unknown opcode/data
0x01c02788:    j	0x64c680c
0x01c0278c:    .word	0x1a036f03 ; unknown opcode/data
0x01c02790:    .word	0x65000976 ; unknown opcode/data
0x01c02794:    .word	0x6d08b60f ; unknown opcode/data
0x01c02798:    .word	0xed0c9e00 ; unknown opcode/data
0x01c0279c:    .word	0x1a032dfb ; unknown opcode/data
0x01c027a0:    .word	0x65000976 ; unknown opcode/data
0x01c027a4:    .word	0x6cffb30c ; unknown opcode/data
0x01c027a8:    .word	0xb70c9bc0 ; unknown opcode/data
0x01c027ac:    .word	0xdfc0ee8c ; unknown opcode/data
0x01c027b0:    .word	0xed8c9ba0 ; unknown opcode/data
0x01c027b4:    lwr	$zero, -0x205f($k0)
0x01c027b8:    .word	0xdf42ea8c ; unknown opcode/data
0x01c027bc:    .word	0x67509705 ; unknown opcode/data
0x01c027c0:    .word	0xef009004 ; unknown opcode/data
0x01c027c4:    .word	0x65006303 ; unknown opcode/data
0x01c027c8:    sb	$v0, 0x5014($t5)
0x01c027cc:    sb	$v0, 0x5018($t5)
0x01c027d0:    sb	$v0, 0x500c($t5)
0x01c027d4:    sb	$v0, 0x5010($t5)
0x01c027d8:    lb	$zero, 0x6f44($t6)
0x01c027dc:    .word	0x6bff63fa ; unknown opcode/data
0x01c027e0:    .word	0x620bd009 ; unknown opcode/data
0x01c027e4:    swc2	$12, -0x2ef6($sp)
0x01c027e8:    .word	0x6704b525 ; unknown opcode/data
0x01c027ec:    .word	0xb2259d80 ; unknown opcode/data
0x01c027f0:    lwr	$zero, 0x74c2($s2)
0x01c027f4:    jalx	0x2318020
0x01c027f8:    .word	0x9d816104 ; unknown opcode/data
0x01c027fc:    .word	0x61097425 ; unknown opcode/data
0x01c02800:    jalx	0x1fc4008
0x01c02804:    .word	0x679d610d ; unknown opcode/data
0x01c02808:    .word	0x6b00c470 ; unknown opcode/data
0x01c0280c:    .word	0x6901c471 ; unknown opcode/data
0x01c02810:    .word	0x6d41100c ; unknown opcode/data
0x01c02814:    sltiu	$a0, $zero, -0x1352
0x01c02818:    lwc1	$f16, 0x67dd($s3)
0x01c0281c:    beq	$zero, $a0, 0x1bf4264
0x01c02820:    .word	0x690067fd ; unknown opcode/data
0x01c02824:    lwc1	$f17, -0x38d0($k1)
0x01c02828:    .word	0x1a036902 ; unknown opcode/data
0x01c0282c:    .word	0xd2060976 ; unknown opcode/data
0x01c02830:    .word	0x6e03b515 ; unknown opcode/data
0x01c02834:    j	0x5d8680c
0x01c02838:    .word	0x6e00ddc0 ; unknown opcode/data
0x01c0283c:    .word	0x6c0667e6 ; unknown opcode/data
0x01c02840:    j	0x64c680c
0x01c02844:    lhu	$a2, 0x67b0($zero)
0x01c02848:    andi	$v0, $gp, 0x6a01
0x01c0284c:    .word	0x04043662 ; unknown opcode/data
0x01c02850:    .word	0xee4c67b1 ; unknown opcode/data
0x01c02854:    j	0x600680c
0x01c02858:    .word	0x6e0067e2 ; unknown opcode/data
0x01c0285c:    .word	0x67b06c01 ; unknown opcode/data
0x01c02860:    j	0x64c680c
0x01c02864:    .word	0x1a0367e6 ; unknown opcode/data
0x01c02868:    .word	0x679009be ; unknown opcode/data
0x01c0286c:    .word	0xef4c6f01 ; unknown opcode/data
0x01c02870:    lhu	$t3, 0x2ffa($t8)
0x01c02874:    lbu	$t1, -0x6ef6($zero)
0x01c02878:    .word	0x6306ef00 ; unknown opcode/data
0x01c0287c:    lb	$zero, 0x6f44($t6)
0x01c02880:    sb	$v0, 0x5014($t5)
0x01c02884:    sb	$v0, 0x5018($t5)
0x01c02888:    sb	$zero, -0x4df4($s4)
0x01c0288c:    .word	0x63fd6d00 ; unknown opcode/data
0x01c02890:    .word	0x620567c5 ; unknown opcode/data
0x01c02894:    j	0x64c680c
0x01c02898:    .word	0x6d0067e5 ; unknown opcode/data
0x01c0289c:    .word	0x67e567c5 ; unknown opcode/data
0x01c028a0:    j	0x64c680c
0x01c028a4:    .word	0x6d006c66 ; unknown opcode/data
0x01c028a8:    .word	0x6c9967e5 ; unknown opcode/data
0x01c028ac:    j	0x64c680c
0x01c028b0:    lhu	$a1, 0x67c5($t8)
0x01c028b4:    .word	0x6303ef00 ; unknown opcode/data
0x01c028b8:    lb	$zero, 0x5998($t6)
0x01c028bc:    .word	0x620563fd ; unknown opcode/data
0x01c028c0:    j	0x888680c
0x01c028c4:    lhu	$a1, 0x6c00($t8)
0x01c028c8:    .word	0x6303ef00 ; unknown opcode/data
0x01c028cc:    .word	0x6b0263fb ; unknown opcode/data
0x01c028d0:    .word	0x6209b231 ; unknown opcode/data
0x01c028d4:    .word	0xd007d108 ; unknown opcode/data
0x01c028d8:    .word	0x1a03da60 ; unknown opcode/data
0x01c028dc:    .word	0x67240976 ; unknown opcode/data
0x01c028e0:    j	0x5ec680c
0x01c028e4:    .word	0x1a036500 ; unknown opcode/data
0x01c028e8:    .word	0x65000976 ; unknown opcode/data
0x01c028ec:    .word	0x6cff6e00 ; unknown opcode/data
0x01c028f0:    .word	0x1a0367e6 ; unknown opcode/data
0x01c028f4:    .word	0x67b10993 ; unknown opcode/data
0x01c028f8:    .word	0x6e00b028 ; unknown opcode/data
0x01c028fc:    .word	0xb52898e0 ; unknown opcode/data
0x01c02900:    ldc1	$f4, -0x4fd8($t8)
0x01c02904:    lbu	$a0, -0x2240($s0)
0x01c02908:    j	0x5d8680c
0x01c0290c:    .word	0x1a03e82c ; unknown opcode/data
0x01c02910:    .word	0x6500097b ; unknown opcode/data
0x01c02914:    .word	0x67e66e00 ; unknown opcode/data
0x01c02918:    .word	0x1a036c06 ; unknown opcode/data
0x01c0291c:    .word	0x67b00993 ; unknown opcode/data
0x01c02920:    j	0x5ec680c
0x01c02924:    .word	0x6e006500 ; unknown opcode/data
0x01c02928:    .word	0x67b06cd8 ; unknown opcode/data
0x01c0292c:    j	0x64c680c
0x01c02930:    .word	0xb41d67e6 ; unknown opcode/data
0x01c02934:    .word	0x9c60b21d ; unknown opcode/data
0x01c02938:    .word	0x1a03da60 ; unknown opcode/data
0x01c0293c:    .word	0x679009be ; unknown opcode/data
0x01c02940:    lhu	$a0, -0x2dfc($zero)
0x01c02944:    .word	0xecac6d01 ; unknown opcode/data
0x01c02948:    .word	0x1a032cf8 ; unknown opcode/data
0x01c0294c:    .word	0x679009be ; unknown opcode/data
0x01c02950:    .word	0x6e002214 ; unknown opcode/data
0x01c02954:    .word	0x6c0667e6 ; unknown opcode/data
0x01c02958:    j	0x64c680c
0x01c0295c:    .word	0x6e0067b0 ; unknown opcode/data
0x01c02960:    .word	0x67b06cd8 ; unknown opcode/data
0x01c02964:    j	0x64c680c
0x01c02968:    .word	0x1a0367e6 ; unknown opcode/data
0x01c0296c:    .word	0x679009be ; unknown opcode/data
0x01c02970:    lhu	$a0, -0x2dfc($s0)
0x01c02974:    .word	0xeeec6f01 ; unknown opcode/data
0x01c02978:    .word	0xb00d2ef8 ; unknown opcode/data
0x01c0297c:    .word	0x6e00a080 ; unknown opcode/data
0x01c02980:    .word	0x1a0367b1 ; unknown opcode/data
0x01c02984:    .word	0x67e60993 ; unknown opcode/data
0x01c02988:    .word	0x6a019709 ; unknown opcode/data
0x01c0298c:    lbu	$a3, -0x6ef8($zero)
0x01c02990:    .word	0x6305ef00 ; unknown opcode/data
0x01c02994:    lb	$zero, 0x5c4c($t6)
0x01c02998:    sb	$v0, 0x5014($t5)
0x01c0299c:    lb	$zero, 0x5abc($t6)
0x01c029a0:    .word	0x00ffffff ; unknown opcode/data
0x01c029a4:    sb	$v0, 0x5000($t5)
0x01c029a8:    lb	$zero, 0x5c50($t6)
0x01c029ac:    lb	$zero, 0x5994($t6)
0x01c029b0:    .word	0x6b0263fb ; unknown opcode/data
0x01c029b4:    .word	0x6209b231 ; unknown opcode/data
0x01c029b8:    .word	0xd007d108 ; unknown opcode/data
0x01c029bc:    .word	0x1a03da60 ; unknown opcode/data
0x01c029c0:    .word	0x67240976 ; unknown opcode/data
0x01c029c4:    j	0x5ec680c
0x01c029c8:    .word	0x1a036500 ; unknown opcode/data
0x01c029cc:    .word	0x65000976 ; unknown opcode/data
0x01c029d0:    .word	0x6cff6e00 ; unknown opcode/data
0x01c029d4:    .word	0x1a0367e6 ; unknown opcode/data
0x01c029d8:    .word	0x67b10993 ; unknown opcode/data
0x01c029dc:    .word	0x6e00b028 ; unknown opcode/data
0x01c029e0:    .word	0xb52898e0 ; unknown opcode/data
0x01c029e4:    ldc1	$f4, -0x4fd8($t8)
0x01c029e8:    lbu	$a0, -0x2240($s0)
0x01c029ec:    j	0x5d8680c
0x01c029f0:    .word	0x1a03e82c ; unknown opcode/data
0x01c029f4:    .word	0x6500097b ; unknown opcode/data
0x01c029f8:    .word	0x67e66e00 ; unknown opcode/data
0x01c029fc:    .word	0x1a036c06 ; unknown opcode/data
0x01c02a00:    .word	0x67b00993 ; unknown opcode/data
0x01c02a04:    j	0x5ec680c
0x01c02a08:    .word	0x6e006500 ; unknown opcode/data
0x01c02a0c:    .word	0x67b06c20 ; unknown opcode/data
0x01c02a10:    j	0x64c680c
0x01c02a14:    .word	0xb41d67e6 ; unknown opcode/data
0x01c02a18:    .word	0x9c60b21d ; unknown opcode/data
0x01c02a1c:    .word	0x1a03da60 ; unknown opcode/data
0x01c02a20:    .word	0x679009be ; unknown opcode/data
0x01c02a24:    lhu	$a0, -0x2dfc($zero)
0x01c02a28:    .word	0xecac6d01 ; unknown opcode/data
0x01c02a2c:    .word	0x1a032cf8 ; unknown opcode/data
0x01c02a30:    .word	0x679009be ; unknown opcode/data
0x01c02a34:    .word	0x6e002214 ; unknown opcode/data
0x01c02a38:    .word	0x6c0667e6 ; unknown opcode/data
0x01c02a3c:    j	0x64c680c
0x01c02a40:    .word	0x6e0067b0 ; unknown opcode/data
0x01c02a44:    .word	0x67b06c20 ; unknown opcode/data
0x01c02a48:    j	0x64c680c
0x01c02a4c:    .word	0x1a0367e6 ; unknown opcode/data
0x01c02a50:    .word	0x679009be ; unknown opcode/data
0x01c02a54:    lhu	$a0, -0x2dfc($s0)
0x01c02a58:    .word	0xeeec6f01 ; unknown opcode/data
0x01c02a5c:    .word	0xb00d2ef8 ; unknown opcode/data
0x01c02a60:    .word	0x6e00a080 ; unknown opcode/data
0x01c02a64:    .word	0x1a0367b1 ; unknown opcode/data
0x01c02a68:    .word	0x67e60993 ; unknown opcode/data
0x01c02a6c:    .word	0x6a009709 ; unknown opcode/data
0x01c02a70:    lbu	$a3, -0x6ef8($zero)
0x01c02a74:    .word	0x6305ef00 ; unknown opcode/data
0x01c02a78:    lb	$zero, 0x5c4c($t6)
0x01c02a7c:    sb	$v0, 0x5014($t5)
0x01c02a80:    lb	$zero, 0x5abc($t6)
0x01c02a84:    .word	0x00ffffff ; unknown opcode/data
0x01c02a88:    sb	$v0, 0x5000($t5)
0x01c02a8c:    lb	$zero, 0x5c50($t6)
0x01c02a90:    lb	$zero, 0x5994($t6)
0x01c02a94:    .word	0x620563fd ; unknown opcode/data
0x01c02a98:    j	0x9b0680c
0x01c02a9c:    lhu	$a1, 0x6500($t8)
0x01c02aa0:    .word	0xef006a01 ; unknown opcode/data
0x01c02aa4:    .word	0x65006303 ; unknown opcode/data
0x01c02aa8:    ldc1	$f12, 0x63fa($zero)
0x01c02aac:    .word	0xb4476b01 ; unknown opcode/data
0x01c02ab0:    .word	0xd10a620b ; unknown opcode/data
0x01c02ab4:    ldc1	$f13, -0x2ff7($t0)
0x01c02ab8:    .word	0xdc60d60e ; unknown opcode/data
0x01c02abc:    .word	0x1a03267e ; unknown opcode/data
0x01c02ac0:    .word	0x65000976 ; unknown opcode/data
0x01c02ac4:    j	0x5ec680c
0x01c02ac8:    .word	0x1a036500 ; unknown opcode/data
0x01c02acc:    .word	0x65000976 ; unknown opcode/data
0x01c02ad0:    .word	0x9ea0b63f ; unknown opcode/data
0x01c02ad4:    .word	0x6006751c ; unknown opcode/data
0x01c02ad8:    lhu	$t4, 0x6e00($t0)
0x01c02adc:    .word	0x1a036cff ; unknown opcode/data
0x01c02ae0:    .word	0x67e60993 ; unknown opcode/data
0x01c02ae4:    .word	0xb43ab13b ; unknown opcode/data
0x01c02ae8:    .word	0x9c409900 ; unknown opcode/data
0x01c02aec:    lbu	$a1, -0x2ffb($t8)
0x01c02af0:    .word	0x72c26f01 ; unknown opcode/data
0x01c02af4:    .word	0x600febec ; unknown opcode/data
0x01c02af8:    .word	0x6104728c ; unknown opcode/data
0x01c02afc:    .word	0x72259c41 ; unknown opcode/data
0x01c02b00:    beq	$zero, $t1, 0x1c1af34
0x01c02b04:    .word	0x610372f8 ; unknown opcode/data
0x01c02b08:    jalx	0x50a7284
0x01c02b0c:    maddu	$ac2, $s0, $gp
0x01c02b10:    .word	0x61036902 ; unknown opcode/data
0x01c02b14:    .word	0x69381003 ; unknown opcode/data
0x01c02b18:    .word	0x69321001 ; unknown opcode/data
0x01c02b1c:    .word	0x69022b02 ; unknown opcode/data
0x01c02b20:    mul	$v0, $t1, $t8
0x01c02b24:    .word	0x6e006003 ; unknown opcode/data
0x01c02b28:    beq	$zero, $v1, 0x1bf8344
0x01c02b2c:    .word	0x6e016c03 ; unknown opcode/data
0x01c02b30:    lhu	$t4, -0x2bfa($t8)
0x01c02b34:    .word	0x7138b028 ; unknown opcode/data
0x01c02b38:    .word	0x6f01e8ec ; unknown opcode/data
0x01c02b3c:    ori	$v0, $zero, 0x6110
0x01c02b40:    andi	$v0, $s4, 0x67bd
0x01c02b44:    lwc1	$f18, -0x3a6f($t0)
0x01c02b48:    .word	0x0404c550 ; unknown opcode/data
0x01c02b4c:    .word	0x1a036d03 ; unknown opcode/data
0x01c02b50:    .word	0xd3070980 ; unknown opcode/data
0x01c02b54:    j	0x5d8680c
0x01c02b58:    lbu	$a3, 0x6500($t8)
0x01c02b5c:    lhu	$t5, 0x6f00($zero)
0x01c02b60:    .word	0x1a03950e ; unknown opcode/data
0x01c02b64:    .word	0x67c30980 ; unknown opcode/data
0x01c02b68:    j	0x5d8680c
0x01c02b6c:    .word	0x1a036500 ; unknown opcode/data
0x01c02b70:    .word	0x6500097b ; unknown opcode/data
0x01c02b74:    .word	0x6e001014 ; unknown opcode/data
0x01c02b78:    .word	0x6c0667e6 ; unknown opcode/data
0x01c02b7c:    j	0x64c680c
0x01c02b80:    lhu	$a2, 0x67b0($s0)
0x01c02b84:    .word	0x67b06791 ; unknown opcode/data
0x01c02b88:    j	0x64c680c
0x01c02b8c:    .word	0x1a036f00 ; unknown opcode/data
0x01c02b90:    .word	0x679009be ; unknown opcode/data
0x01c02b94:    lhu	$a1, -0x2dfb($s0)
0x01c02b98:    .word	0xee6c6b01 ; unknown opcode/data
0x01c02b9c:    .word	0xb40f2ef8 ; unknown opcode/data
0x01c02ba0:    .word	0x9ca06a02 ; unknown opcode/data
0x01c02ba4:    lhu	$a1, -0x2afb($t8)
0x01c02ba8:    addiu	$a1, $ra, -0x10b4
0x01c02bac:    sb	$zero, -0x4ff4($a0)
0x01c02bb0:    lhu	$a2, -0x6af4($s0)
0x01c02bb4:    j	0x64c680c
0x01c02bb8:    lhu	$t3, 0x6f00($t8)
0x01c02bbc:    lbu	$t2, 0x6a01($t0)
0x01c02bc0:    .word	0xef009009 ; unknown opcode/data
0x01c02bc4:    .word	0x65006306 ; unknown opcode/data
0x01c02bc8:    lb	$zero, 0x5c4c($t6)
0x01c02bcc:    lb	$zero, 0x6f44($t6)
0x01c02bd0:    sb	$v0, 0x5014($t5)
0x01c02bd4:    .word	0x00ffffff ; unknown opcode/data
0x01c02bd8:    sb	$v0, 0x500c($t5)
0x01c02bdc:    lb	$zero, 0x5994($t6)
0x01c02be0:    lwr	$v0, -0x4cce($k0)
0x01c02be4:    .word	0xec4a63ff ; unknown opcode/data
0x01c02be8:    .word	0xd000d101 ; unknown opcode/data
0x01c02bec:    .word	0xdd806104 ; unknown opcode/data
0x01c02bf0:    .word	0x6a00de40 ; unknown opcode/data
0x01c02bf4:    swc2	$3, 0x1055($s4)
0x01c02bf8:    lwr	$at, 0x6106($t8)
0x01c02bfc:    .word	0x67f0a340 ; unknown opcode/data
0x01c02c00:    .word	0x6b004aff ; unknown opcode/data
0x01c02c04:    .word	0x6a001006 ; unknown opcode/data
0x01c02c08:    .word	0xde40dd40 ; unknown opcode/data
0x01c02c0c:    beq	$v0, $t0, 0x1bfcd24
0x01c02c10:    .word	0x9f274b01 ; unknown opcode/data
0x01c02c14:    .word	0x6103ec23 ; unknown opcode/data
0x01c02c18:    .word	0x4f1ceb42 ; unknown opcode/data
0x01c02c1c:    .word	0x6f1c61f9 ; unknown opcode/data
0x01c02c20:    swc2	$18, -0x1408($s0)
0x01c02c24:    lwr	$v0, -0x1fb7($s1)
0x01c02c28:    lwr	$zero, -0x659f($s7)
0x01c02c2c:    swc2	$18, -0x1688($zero)
0x01c02c30:    .word	0xec03e0e1 ; unknown opcode/data
0x01c02c34:    .word	0x67676003 ; unknown opcode/data
0x01c02c38:    beq	$zero, $t9, 0x1c1cc3c
0x01c02c3c:    lwr	$v1, -0x651c($s1)
0x01c02c40:    swc2	$18, -0x10c8($t8)
0x01c02c44:    .word	0xec63e06d ; unknown opcode/data
0x01c02c48:    .word	0x67706004 ; unknown opcode/data
0x01c02c4c:    .word	0x680167f0 ; unknown opcode/data
0x01c02c50:    lwr	$a2, 0x100e($s0)
0x01c02c54:    swc2	$24, -0x651b($a3)
0x01c02c58:    sc	$at, -0x16ee($t9)
0x01c02c5c:    .word	0x6105ec03 ; unknown opcode/data
0x01c02c60:    .word	0xdd406a00 ; unknown opcode/data
0x01c02c64:    swc2	$5, -0x21c0($v0)
0x01c02c68:    .word	0x67e3101b ; unknown opcode/data
0x01c02c6c:    andi	$t4, $t0, 0x6802
0x01c02c70:    lwr	$v0, -0x1dd7($s2)
0x01c02c74:    .word	0x67671001 ; unknown opcode/data
0x01c02c78:    .word	0xece3e75d ; unknown opcode/data
0x01c02c7c:    sdc1	$f31, 0x60fc($ra)
0x01c02c80:    swc2	$12, 0x681f($a0)
0x01c02c84:    .word	0xf002200b ; unknown opcode/data
0x01c02c88:    swc2	$11, 0x6f00($ra)
0x01c02c8c:    .word	0xdd60eb8c ; unknown opcode/data
0x01c02c90:    .word	0x4b00f002 ; unknown opcode/data
0x01c02c94:    .word	0xf002de60 ; unknown opcode/data
0x01c02c98:    beq	$zero, $v0, 0x1c1d49c
0x01c02c9c:    .word	0xdee0dd60 ; unknown opcode/data
0x01c02ca0:    lbu	$zero, -0x6eff($zero)
0x01c02ca4:    .word	0x6301e820 ; unknown opcode/data
0x01c02ca8:    lb	$zero, 0x58d8($t6)
0x01c02cac:    .word	0x620563fd ; unknown opcode/data
0x01c02cb0:    j	0x5ec680c
0x01c02cb4:    .word	0x1a036500 ; unknown opcode/data
0x01c02cb8:    .word	0x65000976 ; unknown opcode/data
0x01c02cbc:    .word	0x67c56d00 ; unknown opcode/data
0x01c02cc0:    .word	0x1a0367e5 ; unknown opcode/data
0x01c02cc4:    .word	0x6cff0993 ; unknown opcode/data
0x01c02cc8:    .word	0x6cab6d00 ; unknown opcode/data
0x01c02ccc:    .word	0x1a0367c5 ; unknown opcode/data
0x01c02cd0:    .word	0x67e50993 ; unknown opcode/data
0x01c02cd4:    .word	0xb2086b01 ; unknown opcode/data
0x01c02cd8:    j	0x5d8680c
0x01c02cdc:    .word	0x6500da60 ; unknown opcode/data
0x01c02ce0:    .word	0x65006500 ; unknown opcode/data
0x01c02ce4:    .word	0x65006500 ; unknown opcode/data
0x01c02ce8:    .word	0x65006500 ; unknown opcode/data
0x01c02cec:    lhu	$a1, 0x6500($t8)
0x01c02cf0:    .word	0x6303ef00 ; unknown opcode/data
0x01c02cf4:    lb	$zero, 0x5c54($t6)
0x01c02cf8:    .word	0x620563fd ; unknown opcode/data
0x01c02cfc:    j	0x5ec680c
0x01c02d00:    .word	0x1a036500 ; unknown opcode/data
0x01c02d04:    .word	0x65000976 ; unknown opcode/data
0x01c02d08:    .word	0x67c56d00 ; unknown opcode/data
0x01c02d0c:    .word	0x1a0367e5 ; unknown opcode/data
0x01c02d10:    .word	0x6cab0993 ; unknown opcode/data
0x01c02d14:    .word	0x67c56d00 ; unknown opcode/data
0x01c02d18:    .word	0x1a0367e5 ; unknown opcode/data
0x01c02d1c:    .word	0x6cff0993 ; unknown opcode/data
0x01c02d20:    sh	$zero, -0x4af4($t4)
0x01c02d24:    .word	0x67c56d00 ; unknown opcode/data
0x01c02d28:    j	0x64c680c
0x01c02d2c:    .word	0x6b0067e5 ; unknown opcode/data
0x01c02d30:    .word	0x1a03b209 ; unknown opcode/data
0x01c02d34:    ldc2	$0, 0x976($s3)
0x01c02d38:    .word	0x65006500 ; unknown opcode/data
0x01c02d3c:    .word	0x65006500 ; unknown opcode/data
0x01c02d40:    .word	0x65006500 ; unknown opcode/data
0x01c02d44:    .word	0x65006500 ; unknown opcode/data
0x01c02d48:    .word	0xef009705 ; unknown opcode/data
0x01c02d4c:    .word	0x65006303 ; unknown opcode/data
0x01c02d50:    lb	$zero, 0x5994($t6)
0x01c02d54:    lb	$zero, 0x5c54($t6)
0x01c02d58:    .word	0x620563fd ; unknown opcode/data
0x01c02d5c:    j	0x8bc680c
0x01c02d60:    lhu	$a1, 0x6500($t8)
0x01c02d64:    .word	0x6303ef00 ; unknown opcode/data
0x01c02d68:    .word	0x63fab24a ; unknown opcode/data
0x01c02d6c:    .word	0x620bea83 ; unknown opcode/data
0x01c02d70:    .word	0xd009d10a ; unknown opcode/data
0x01c02d74:    ldc1	$f14, -0x2af3($s0)
0x01c02d78:    swc2	$5, 0x6001($v0)
0x01c02d7c:    .word	0xb647b346 ; unknown opcode/data
0x01c02d80:    .word	0x9e609b00 ; unknown opcode/data
0x01c02d84:    swc2	$11, -0x1bff($s3)
0x01c02d88:    .word	0x6d00940e ; unknown opcode/data
0x01c02d8c:    .word	0xdca0ea0c ; unknown opcode/data
0x01c02d90:    lhu	$t5, 0x2240($t0)
0x01c02d94:    sc	$s1, -0x1d9b($a1)
0x01c02d98:    .word	0x613bec23 ; unknown opcode/data
0x01c02d9c:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c02da0:    sdc1	$f31, -0x1594($ra)
0x01c02da4:    swc2	$12, 0x691f($t0)
0x01c02da8:    .word	0xed4bd204 ; unknown opcode/data
0x01c02dac:    lhu	$a0, -0x12d4($zero)
0x01c02db0:    swc1	$f5, -0x1ac5($a2)
0x01c02db4:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c02db8:    swc2	$3, -0x16b4($t9)
0x01c02dbc:    .word	0x6014d105 ; unknown opcode/data
0x01c02dc0:    .word	0x67a76790 ; unknown opcode/data
0x01c02dc4:    .word	0xd30767c3 ; unknown opcode/data
0x01c02dc8:    j	0xaa8680c
0x01c02dcc:    lhu	$t6, -0x28fa($s0)
0x01c02dd0:    .word	0x9e409307 ; unknown opcode/data
0x01c02dd4:    sc	$s5, -0x68fa($s3)
0x01c02dd8:    lhu	$a0, -0x2160($zero)
0x01c02ddc:    .word	0x6e1ff7ff ; unknown opcode/data
0x01c02de0:    sc	$at, -0x1e79($v1)
0x01c02de4:    swc2	$12, -0x1883($t6)
0x01c02de8:    .word	0x679067a7 ; unknown opcode/data
0x01c02dec:    .word	0xd30767d1 ; unknown opcode/data
0x01c02df0:    j	0xaa8680c
0x01c02df4:    lhu	$t6, -0x28fa($t0)
0x01c02df8:    .word	0x9dc09706 ; unknown opcode/data
0x01c02dfc:    swc1	$f17, -0x6cf9($s1)
0x01c02e00:    addi	$sp, $s1, -0x2280
0x01c02e04:    lhu	$a1, -0x69f3($t0)
0x01c02e08:    swc1	$f19, -0x1fdf($s5)
0x01c02e0c:    swc1	$f5, -0x2bf3($t9)
0x01c02e10:    .word	0x67271002 ; unknown opcode/data
0x01c02e14:    lhu	$t5, 0x6a01($zero)
0x01c02e18:    .word	0xec7b2435 ; unknown opcode/data
0x01c02e1c:    swc2	$5, 0x2b01($a3)
0x01c02e20:    ldc1	$f4, -0x10ee($t8)
0x01c02e24:    beq	$zero, $s0, 0x1c1ea28
0x01c02e28:    .word	0x67b16790 ; unknown opcode/data
0x01c02e2c:    .word	0xd30767c3 ; unknown opcode/data
0x01c02e30:    j	0xaa8680c
0x01c02e34:    lhu	$t6, -0x28fa($s0)
0x01c02e38:    .word	0x9ea09307 ; unknown opcode/data
0x01c02e3c:    swc1	$f17, -0x1f9f($t3)
0x01c02e40:    lhu	$a2, -0x2180($t8)
0x01c02e44:    .word	0x4f01e165 ; unknown opcode/data
0x01c02e48:    .word	0xef839404 ; unknown opcode/data
0x01c02e4c:    slti	$t4, $s7, 0x6002
0x01c02e50:    addi	$s5, $s0, 0x1016
0x01c02e54:    sdc1	$f31, -0x68f3($ra)
0x01c02e58:    .word	0xef7b6a1f ; unknown opcode/data
0x01c02e5c:    swc2	$5, 0x2b01($a3)
0x01c02e60:    swc2	$12, -0x14f0($k0)
0x01c02e64:    .word	0x67c3230f ; unknown opcode/data
0x01c02e68:    .word	0x67b16790 ; unknown opcode/data
0x01c02e6c:    j	0xaa8680c
0x01c02e70:    lbu	$t6, -0x2cf9($t0)
0x01c02e74:    lwr	$zero, -0x6cf9($t6)
0x01c02e78:    ldc2	$0, -0x199f($t0)
0x01c02e7c:    .word	0x6d092a03 ; unknown opcode/data
0x01c02e80:    beq	$zero, $at, 0x1bfd930
0x01c02e84:    lhu	$t3, 0x6a00($t8)
0x01c02e88:    lbu	$t1, -0x6ef6($zero)
0x01c02e8c:    .word	0x6306ef00 ; unknown opcode/data
0x01c02e90:    .word	0x003fffff ; unknown opcode/data
0x01c02e94:    lb	$zero, 0x5c48($t6)
0x01c02e98:    lb	$zero, 0x5990($t6)
0x01c02e9c:    .word	0x63fab230 ; unknown opcode/data
0x01c02ea0:    .word	0xd10aea83 ; unknown opcode/data
0x01c02ea4:    .word	0x620bd009 ; unknown opcode/data
0x01c02ea8:    .word	0x67056724 ; unknown opcode/data
0x01c02eac:    swc2	$5, 0x6001($v0)
0x01c02eb0:    swc2	$12, -0x4cd4($t9)
0x01c02eb4:    swc2	$5, 0x2301($v0)
0x01c02eb8:    .word	0x67912808 ; unknown opcode/data
0x01c02ebc:    .word	0x1a030504 ; unknown opcode/data
0x01c02ec0:    .word	0x06050af8 ; unknown opcode/data
0x01c02ec4:    ldc1	$f7, -0x6bfb($zero)
0x01c02ec8:    .word	0xb5261012 ; unknown opcode/data
0x01c02ecc:    .word	0xed0cd007 ; unknown opcode/data
0x01c02ed0:    swc2	$5, 0x2501($v0)
0x01c02ed4:    .word	0xee0eb624 ; unknown opcode/data
0x01c02ed8:    .word	0x6790260a ; unknown opcode/data
0x01c02edc:    .word	0x1a030504 ; unknown opcode/data
0x01c02ee0:    .word	0x06050af8 ; unknown opcode/data
0x01c02ee4:    swc2	$14, -0x68fc($a3)
0x01c02ee8:    swc2	$5, 0x2002($v0)
0x01c02eec:    .word	0x6791100b ; unknown opcode/data
0x01c02ef0:    .word	0x1a030504 ; unknown opcode/data
0x01c02ef4:    .word	0x06050af8 ; unknown opcode/data
0x01c02ef8:    .word	0xd2069004 ; unknown opcode/data
0x01c02efc:    .word	0x6801e90e ; unknown opcode/data
0x01c02f00:    swc2	$5, 0x2120($v0)
0x01c02f04:    swc2	$11, 0x6908($s1)
0x01c02f08:    .word	0xb3181023 ; unknown opcode/data
0x01c02f0c:    sc	$s1, -0x6480($s4)
0x01c02f10:    .word	0xf0029206 ; unknown opcode/data
0x01c02f14:    .word	0x61047200 ; unknown opcode/data
0x01c02f18:    j	0xa94680c
0x01c02f1c:    beq	$zero, $v1, 0x1c1c320
0x01c02f20:    j	0x8cc680c
0x01c02f24:    swc2	$13, 0x6500($v0)
0x01c02f28:    .word	0xb20f9405 ; unknown opcode/data
0x01c02f2c:    .word	0xec4a6dff ; unknown opcode/data
0x01c02f30:    .word	0x6006e8ac ; unknown opcode/data
0x01c02f34:    .word	0x1a030504 ; unknown opcode/data
0x01c02f38:    .word	0x06050af8 ; unknown opcode/data
0x01c02f3c:    beq	$zero, $at, 0x1bf7758
0x01c02f40:    lbu	$a0, -0x2dfc($s0)
0x01c02f44:    swc2	$10, -0x69f9($s6)
0x01c02f48:    .word	0x6a0061e0 ; unknown opcode/data
0x01c02f4c:    .word	0x4af62801 ; unknown opcode/data
0x01c02f50:    lbu	$t2, -0x68f5($t0)
0x01c02f54:    .word	0xef009009 ; unknown opcode/data
0x01c02f58:    .word	0x65006306 ; unknown opcode/data
0x01c02f5c:    .word	0x003fffff ; unknown opcode/data
0x01c02f60:    sc	$zero, ($zero)
0x01c02f64:    .word	0x00400000 ; unknown opcode/data
0x01c02f68:    lb	$zero, 0x5c48($t6)
0x01c02f6c:    .word	0x63fdb212 ; unknown opcode/data
0x01c02f70:    .word	0x6205ea83 ; unknown opcode/data
0x01c02f74:    .word	0x6001d004 ; unknown opcode/data
0x01c02f78:    .word	0xb310e845 ; unknown opcode/data
0x01c02f7c:    addi	$at, $t8, -0x1474
0x01c02f80:    sdc1	$f0, -0x17bb($t4)
0x01c02f84:    .word	0x6d073382 ; unknown opcode/data
0x01c02f88:    beql	$t8, $v1, 0x1bfde3c
0x01c02f8c:    .word	0x6003b20c ; unknown opcode/data
0x01c02f90:    swc1	$f1, -0x6600($zero)
0x01c02f94:    lwr	$zero, 0x1009($s5)
0x01c02f98:    sc	$t7, 0x6a03($s3)
0x01c02f9c:    sdc1	$f0, -0x1b47($t4)
0x01c02fa0:    .word	0x1a033760 ; unknown opcode/data
0x01c02fa4:    swc1	$f1, 0x738($s7)
0x01c02fa8:    .word	0x67509705 ; unknown opcode/data
0x01c02fac:    .word	0xef009004 ; unknown opcode/data
0x01c02fb0:    .word	0x65006303 ; unknown opcode/data
0x01c02fb4:    .word	0x003fffff ; unknown opcode/data
0x01c02fb8:    sc	$zero, ($zero)
0x01c02fbc:    lb	$zero, 0x5c48($t6)
0x01c02fc0:    .word	0xd00463fd ; unknown opcode/data
0x01c02fc4:    .word	0xb4146704 ; unknown opcode/data
0x01c02fc8:    .word	0x1a036205 ; unknown opcode/data
0x01c02fcc:    .word	0x9c400976 ; unknown opcode/data
0x01c02fd0:    .word	0x6b01b212 ; unknown opcode/data
0x01c02fd4:    j	0x5d8680c
0x01c02fd8:    .word	0x6e01da60 ; unknown opcode/data
0x01c02fdc:    .word	0x67b06c85 ; unknown opcode/data
0x01c02fe0:    j	0x64c680c
0x01c02fe4:    .word	0x1a0367e6 ; unknown opcode/data
0x01c02fe8:    .word	0x65000976 ; unknown opcode/data
0x01c02fec:    .word	0x6d08b70c ; unknown opcode/data
0x01c02ff0:    .word	0xedcc9fc0 ; unknown opcode/data
0x01c02ff4:    .word	0x1a032dfb ; unknown opcode/data
0x01c02ff8:    .word	0x65000976 ; unknown opcode/data
0x01c02ffc:    .word	0xb40ab209 ; unknown opcode/data
0x01c03000:    teqi	$zero, 0x1b03
0x01c03004:    .word	0x1b039a00 ; unknown opcode/data
0x01c03008:    .word	0x6790040c ; unknown opcode/data
0x01c0300c:    lbu	$a0, -0x68fb($zero)
0x01c03010:    .word	0x6303ef00 ; unknown opcode/data
0x01c03014:    sb	$v0, 0x5014($t5)
0x01c03018:    sb	$v0, 0x5018($t5)
0x01c0301c:    sb	$v0, 0x500c($t5)
0x01c03020:    sb	$v0, 0x5010($t5)
0x01c03024:    pref	0xc, 0x1111($a2)
0x01c03028:    .word	0xd10863fb ; unknown opcode/data
0x01c0302c:    .word	0x69ffd007 ; unknown opcode/data
0x01c03030:    .word	0x6c006704 ; unknown opcode/data
0x01c03034:    .word	0x1a036209 ; unknown opcode/data
0x01c03038:    swc2	$12, 0x9be($t5)
0x01c0303c:    j	0xfc0680c
0x01c03040:    .word	0xb7186c00 ; unknown opcode/data
0x01c03044:    .word	0x6c0067dd ; unknown opcode/data
0x01c03048:    .word	0x9f4067bd ; unknown opcode/data
0x01c0304c:    .word	0x1a03c591 ; unknown opcode/data
0x01c03050:    lwc1	$f16, 0x976($s1)
0x01c03054:    .word	0x6b03b214 ; unknown opcode/data
0x01c03058:    j	0x5d8680c
0x01c0305c:    .word	0x6e00da60 ; unknown opcode/data
0x01c03060:    .word	0x6c0667e6 ; unknown opcode/data
0x01c03064:    j	0x64c680c
0x01c03068:    .word	0x6e0067b0 ; unknown opcode/data
0x01c0306c:    .word	0x040467e6 ; unknown opcode/data
0x01c03070:    j	0x600680c
0x01c03074:    .word	0x6c816d01 ; unknown opcode/data
0x01c03078:    .word	0x6e0367b0 ; unknown opcode/data
0x01c0307c:    j	0x64c680c
0x01c03080:    .word	0x1a036f00 ; unknown opcode/data
0x01c03084:    .word	0x679009be ; unknown opcode/data
0x01c03088:    swc2	$12, 0x6b01($k0)
0x01c0308c:    .word	0x1a032bfa ; unknown opcode/data
0x01c03090:    .word	0x6c000bf0 ; unknown opcode/data
0x01c03094:    lbu	$t0, -0x68f7($t0)
0x01c03098:    .word	0xef009007 ; unknown opcode/data
0x01c0309c:    .word	0x65006305 ; unknown opcode/data
0x01c030a0:    sb	$v0, 0x5014($t5)
0x01c030a4:    sb	$v0, 0x5018($t5)
0x01c030a8:    .word	0xd00763fb ; unknown opcode/data
0x01c030ac:    .word	0x67046aff ; unknown opcode/data
0x01c030b0:    .word	0x6209b32d ; unknown opcode/data
0x01c030b4:    swc2	$12, -0x2ef8($v0)
0x01c030b8:    swc2	$12, -0x64a0($s5)
0x01c030bc:    addi	$t4, $zero, -0x4cd5
0x01c030c0:    .word	0x73c29b60 ; unknown opcode/data
0x01c030c4:    .word	0x738c6012 ; unknown opcode/data
0x01c030c8:    .word	0x737f6010 ; unknown opcode/data
0x01c030cc:    .word	0x732c600e ; unknown opcode/data
0x01c030d0:    .word	0x600c6968 ; unknown opcode/data
0x01c030d4:    beq	$zero, $t2, 0x1c1d4e0
0x01c030d8:    .word	0x6f2c9bc0 ; unknown opcode/data
0x01c030dc:    .word	0x5e01eeee ; unknown opcode/data
0x01c030e0:    .word	0x698867b8 ; unknown opcode/data
0x01c030e4:    swc2	$12, -0x1355($t4)
0x01c030e8:    .word	0x69401001 ; unknown opcode/data
0x01c030ec:    .word	0x61027201 ; unknown opcode/data
0x01c030f0:    beq	$zero, $a1, 0x1befd70
0x01c030f4:    .word	0x72036b00 ; unknown opcode/data
0x01c030f8:    .word	0x6102d304 ; unknown opcode/data
0x01c030fc:    .word	0xd304b31d ; unknown opcode/data
0x01c03100:    .word	0x9c60b41a ; unknown opcode/data
0x01c03104:    .word	0x6105732c ; unknown opcode/data
0x01c03108:    .word	0x1a036c00 ; unknown opcode/data
0x01c0310c:    .word	0x67b10c0a ; unknown opcode/data
0x01c03110:    .word	0x731c100d ; unknown opcode/data
0x01c03114:    .word	0x6c00600b ; unknown opcode/data
0x01c03118:    .word	0x1a0367b1 ; unknown opcode/data
0x01c0311c:    .word	0xd20509f7 ; unknown opcode/data
0x01c03120:    addi	$a0, $s0, -0x6dfb
0x01c03124:    .word	0x1a039404 ; unknown opcode/data
0x01c03128:    .word	0x67b109f7 ; unknown opcode/data
0x01c0312c:    sh	$zero, -0x4aee($t4)
0x01c03130:    lhu	$a0, 0x6e00($t0)
0x01c03134:    j	0x64c680c
0x01c03138:    .word	0xb10b67e6 ; unknown opcode/data
0x01c0313c:    addi	$v1, $zero, -0x66a0
0x01c03140:    swc2	$13, 0x6a01($s3)
0x01c03144:    .word	0x68021003 ; unknown opcode/data
0x01c03148:    swc2	$12, -0x15f5($s3)
0x01c0314c:    .word	0x1a03b10b ; unknown opcode/data
0x01c03150:    swc2	$12, 0x976($t2)
0x01c03154:    .word	0x6a01b604 ; unknown opcode/data
0x01c03158:    lhu	$t1, -0x21e0($t8)
0x01c0315c:    lbu	$a3, -0x6ef8($zero)
0x01c03160:    .word	0x6305ef00 ; unknown opcode/data
0x01c03164:    sb	$v0, 0x5014($t5)
0x01c03168:    lb	$zero, 0x6f44($t6)
0x01c0316c:    .word	0x00400000 ; unknown opcode/data
0x01c03170:    .word	0x00800000 ; unknown opcode/data
0x01c03174:    lb	$zero, 0x5994($t6)
0x01c03178:    .word	0xfffeffff ; unknown opcode/data
0x01c0317c:    .word	0x6bff63fb ; unknown opcode/data
0x01c03180:    .word	0xee6ced6c ; unknown opcode/data
0x01c03184:    .word	0xd007d108 ; unknown opcode/data
0x01c03188:    .word	0x67046727 ; unknown opcode/data
0x01c0318c:    swc2	$12, 0x6209($t3)
0x01c03190:    ldc1	$f4, -0x1794($t0)
0x01c03194:    j	0x5d8680c
0x01c03198:    .word	0xb611d605 ; unknown opcode/data
0x01c0319c:    swc2	$12, 0x6a2f($s1)
0x01c031a0:    j	0x5d8680c
0x01c031a4:    lhu	$a1, -0x21c0($t8)
0x01c031a8:    ori	$zero, $s7, 0x9404
0x01c031ac:    sdc1	$f31, 0x3590($k1)
0x01c031b0:    .word	0xeead6b10 ; unknown opcode/data
0x01c031b4:    .word	0xee6cb20b ; unknown opcode/data
0x01c031b8:    .word	0x1a03dac0 ; unknown opcode/data
0x01c031bc:    .word	0x6c0009da ; unknown opcode/data
0x01c031c0:    .word	0x1a036790 ; unknown opcode/data
0x01c031c4:    .word	0x67b10c2a ; unknown opcode/data
0x01c031c8:    j	0x5d8680c
0x01c031cc:    lhu	$t1, 0x6500($t8)
0x01c031d0:    lbu	$t0, 0x6a01($t0)
0x01c031d4:    .word	0xef009007 ; unknown opcode/data
0x01c031d8:    .word	0x65006305 ; unknown opcode/data
0x01c031dc:    sb	$v0, 0x501c($t5)
0x01c031e0:    sb	$v0, 0x5014($t5)
0x01c031e4:    .word	0xd00463fd ; unknown opcode/data
0x01c031e8:    .word	0x67046205 ; unknown opcode/data
0x01c031ec:    swc2	$5, 0x2c01($v0)
0x01c031f0:    .word	0x6d09b44a ; unknown opcode/data
0x01c031f4:    .word	0x6c01dca0 ; unknown opcode/data
0x01c031f8:    .word	0x67a46f00 ; unknown opcode/data
0x01c031fc:    jal	0x17c680c
0x01c03200:    .word	0xb4476e02 ; unknown opcode/data
0x01c03204:    .word	0x1a0367b0 ; unknown opcode/data
0x01c03208:    .word	0x6e000280 ; unknown opcode/data
0x01c0320c:    .word	0xb446b345 ; unknown opcode/data
0x01c03210:    .word	0x1b03b046 ; unknown opcode/data
0x01c03214:    ldc2	$0, 0x40c($k0)
0x01c03218:    teqi	$zero, 0x1b03
0x01c0321c:    .word	0x1b039880 ; unknown opcode/data
0x01c03220:    lwr	$at, 0x40c($a0)
0x01c03224:    teqi	$zero, 0x1b03
0x01c03228:    lwr	$zero, -0x677e($v0)
0x01c0322c:    .word	0x6111721c ; unknown opcode/data
0x01c03230:    .word	0x1b03b43f ; unknown opcode/data
0x01c03234:    .word	0x6500040c ; unknown opcode/data
0x01c03238:    jalx	0x8e26304
0x01c0323c:    .word	0x6c016104 ; unknown opcode/data
0x01c03240:    .word	0x6e0267a4 ; unknown opcode/data
0x01c03244:    .word	0x6d021003 ; unknown opcode/data
0x01c03248:    .word	0x67c56c01 ; unknown opcode/data
0x01c0324c:    jal	0x17c680c
0x01c03250:    .word	0xb3366f00 ; unknown opcode/data
0x01c03254:    .word	0x72c29b40 ; unknown opcode/data
0x01c03258:    .word	0x728c6005 ; unknown opcode/data
0x01c0325c:    lwr	$at, 0x6112($ra)
0x01c03260:    .word	0x61347725 ; unknown opcode/data
0x01c03264:    .word	0xb0336a80 ; unknown opcode/data
0x01c03268:    ldc2	$0, 0x6d50($v0)
0x01c0326c:    .word	0x6f00ebab ; unknown opcode/data
0x01c03270:    .word	0xb432b631 ; unknown opcode/data
0x01c03274:    .word	0xb0326a30 ; unknown opcode/data
0x01c03278:    lwc1	$f0, -0x3ba0($s7)
0x01c0327c:    .word	0x6b35c040 ; unknown opcode/data
0x01c03280:    .word	0x727f1011 ; unknown opcode/data
0x01c03284:    .word	0x6bff6113 ; unknown opcode/data
0x01c03288:    .word	0xb42a4b01 ; unknown opcode/data
0x01c0328c:    .word	0xdc606a5d ; unknown opcode/data
0x01c03290:    .word	0x6b7ae84b ; unknown opcode/data
0x01c03294:    .word	0x6e75b728 ; unknown opcode/data
0x01c03298:    .word	0xb429b528 ; unknown opcode/data
0x01c0329c:    lwc1	$f0, -0x3ba0($t8)
0x01c032a0:    .word	0x6b38c5c0 ; unknown opcode/data
0x01c032a4:    lwc1	$f0, -0x4ad9($t3)
0x01c032a8:    beq	$at, $v0, 0x1c1ded8
0x01c032ac:    .word	0x610e721c ; unknown opcode/data
0x01c032b0:    .word	0x4e016eff ; unknown opcode/data
0x01c032b4:    .word	0xb51f6b5d ; unknown opcode/data
0x01c032b8:    .word	0xec6b6850 ; unknown opcode/data
0x01c032bc:    .word	0xb21eddc0 ; unknown opcode/data
0x01c032c0:    .word	0xb61eef0b ; unknown opcode/data
0x01c032c4:    lwc1	$f0, -0x3d80($s7)
0x01c032c8:    beq	$zero, $t4, 0x1c1df8c
0x01c032cc:    .word	0x6eff6b5d ; unknown opcode/data
0x01c032d0:    .word	0x4e01ec6b ; unknown opcode/data
0x01c032d4:    .word	0xb218b517 ; unknown opcode/data
0x01c032d8:    .word	0xb7186875 ; unknown opcode/data
0x01c032dc:    ll	$zero, -0x2240($s4)
0x01c032e0:    .word	0x6b7ac700 ; unknown opcode/data
0x01c032e4:    .word	0x6838b216 ; unknown opcode/data
0x01c032e8:    ll	$zero, -0x48ea($s3)
0x01c032ec:    .word	0x6b01c700 ; unknown opcode/data
0x01c032f0:    swc2	$11, -0x4deb($k1)
0x01c032f4:    ll	$zero, 0x6e67($s3)
0x01c032f8:    .word	0xb414edcb ; unknown opcode/data
0x01c032fc:    .word	0xb714b30d ; unknown opcode/data
0x01c03300:    lwc1	$f0, 0x6866($a1)
0x01c03304:    .word	0x1b039b80 ; unknown opcode/data
0x01c03308:    lwc1	$f0, 0x40c($t8)
0x01c0330c:    .word	0xb2119705 ; unknown opcode/data
0x01c03310:    .word	0xef009004 ; unknown opcode/data
0x01c03314:    .word	0x65006303 ; unknown opcode/data
0x01c03318:    sb	$zero, 0xac($t5)
0x01c0331c:    .word	0x025317c0 ; unknown opcode/data
0x01c03320:    lb	$zero, 0x5c48($t6)
0x01c03324:    bnel	$t2, $s5, 0x1c18cc0
0x01c03328:    lb	$zero, 0x6f44($t6)
0x01c0332c:    swl	$t2, -0x4445($s5)
0x01c03330:    lb	$zero, 0x5990($t6)
0x01c03334:    lb	$zero, 0x5994($t6)
0x01c03338:    lb	$zero, 0x5995($t6)
0x01c0333c:    lb	$zero, 0x5996($t6)
0x01c03340:    lb	$zero, 0x5997($t6)
0x01c03344:    lb	$zero, 0x5998($t6)
0x01c03348:    lb	$zero, 0x599a($t6)
0x01c0334c:    lb	$zero, 0x5999($t6)
0x01c03350:    lb	$zero, 0x58d8($t6)
0x01c03354:    .word	0x6affb312 ; unknown opcode/data
0x01c03358:    lwr	$zero, -0x1554($sp)
0x01c0335c:    .word	0xb3119dc0 ; unknown opcode/data
0x01c03360:    lwc1	$f0, -0x1c6f($v0)
0x01c03364:    .word	0x67432a08 ; unknown opcode/data
0x01c03368:    sb	$zero, -0x4cf1($s7)
0x01c0336c:    .word	0x4a012f04 ; unknown opcode/data
0x01c03370:    .word	0x61fbea6a ; unknown opcode/data
0x01c03374:    .word	0xb30d1009 ; unknown opcode/data
0x01c03378:    .word	0x6a01f280 ; unknown opcode/data
0x01c0337c:    swc2	$11, -0x5480($s2)
0x01c03380:    lwc2	$0, -0x1574($k0)
0x01c03384:    .word	0xddc0e820 ; unknown opcode/data
0x01c03388:    swl	$zero, -0x4cf8($ra)
0x01c0338c:    .word	0xf2c06cff ; unknown opcode/data
0x01c03390:    .word	0x4c026a00 ; unknown opcode/data
0x01c03394:    .word	0xec8beaed ; unknown opcode/data
0x01c03398:    .word	0x650017f3 ; unknown opcode/data
0x01c0339c:    lb	$zero, 0x5574($t6)
0x01c033a0:    lb	$zero, 0x5ce8($t6)
0x01c033a4:    lb	$zero, 0x5cef($t6)
0x01c033a8:    lb	$zero, 0x557a($t6)
0x01c033ac:    sb	$zero, -0x4cf8($k0)
0x01c033b0:    .word	0xf0022203 ; unknown opcode/data
0x01c033b4:    beq	$zero, $v0, 0x1c1dfb8
0x01c033b8:    .word	0x6b00f102 ; unknown opcode/data
0x01c033bc:    .word	0x6a00f200 ; unknown opcode/data
0x01c033c0:    .word	0xf004ea6d ; unknown opcode/data
0x01c033c4:    swc2	$0, 0x6c00($at)
0x01c033c8:    .word	0x6500ea8d ; unknown opcode/data
0x01c033cc:    lb	$zero, 0x5c5e($t6)
0x01c033d0:    .word	0x620b63fa ; unknown opcode/data
0x01c033d4:    .word	0xb215d00a ; unknown opcode/data
0x01c033d8:    addi	$v0, $s0, -0x65c0
0x01c033dc:    .word	0x6c02ea40 ; unknown opcode/data
0x01c033e0:    .word	0x6d006e01 ; unknown opcode/data
0x01c033e4:    .word	0xb012679d ; unknown opcode/data
0x01c033e8:    lwc1	$f31, 0x67fd($a2)
0x01c033ec:    lwc1	$f0, -0xfe0($a1)
0x01c033f0:    lwc1	$f29, -0x6780($sp)
0x01c033f4:    .word	0xf000c7be ; unknown opcode/data
0x01c033f8:    .word	0x1a03051d ; unknown opcode/data
0x01c033fc:    .word	0x65000691 ; unknown opcode/data
0x01c03400:    bltzal	$s4, 0x1c09c10
0x01c03404:    .word	0xb40b9880 ; unknown opcode/data
0x01c03408:    .word	0x066f1a03 ; unknown opcode/data
0x01c0340c:    .word	0x6b006d00 ; unknown opcode/data
0x01c03410:    .word	0xf00867e3 ; unknown opcode/data
0x01c03414:    .word	0xb5076c00 ; unknown opcode/data
0x01c03418:    .word	0x1a0367c3 ; unknown opcode/data
0x01c0341c:    .word	0xd304066e ; unknown opcode/data
0x01c03420:    lbu	$t2, -0x68f5($zero)
0x01c03424:    .word	0x6306ef00 ; unknown opcode/data
0x01c03428:    lb	$zero, 0x5c58($t6)
0x01c0342c:    lb	$zero, 0x599c($t6)
0x01c03430:    lb	$zero, 0x4039($t6)
0x01c03434:    .word	0x63fc6bff ; unknown opcode/data
0x01c03438:    .word	0x6207ec6c ; unknown opcode/data
0x01c0343c:    .word	0xd005d106 ; unknown opcode/data
0x01c03440:    sltiu	$ra, $zero, 0x6a01
0x01c03444:    .word	0x9d80b512 ; unknown opcode/data
0x01c03448:    .word	0xb0129c20 ; unknown opcode/data
0x01c0344c:    swc2	$12, -0x5fc0($s3)
0x01c03450:    .word	0x600a7201 ; unknown opcode/data
0x01c03454:    sh	$zero, -0x48f0($fp)
0x01c03458:    jalx	0x807b9b0
0x01c0345c:    .word	0xb40f6005 ; unknown opcode/data
0x01c03460:    swc2	$12, -0x5bc0($k0)
0x01c03464:    .word	0x61047301 ; unknown opcode/data
0x01c03468:    sb	$zero, -0x4cf6($k0)
0x01c0346c:    beq	$zero, $a2, 0x1c1dc70
0x01c03470:    bne	$a0, $sp, 0x1c09c80
0x01c03474:    addi	$v0, $s0, 0x6c00
0x01c03478:    ll	$zero, 0x6d01($a1)
0x01c0347c:    .word	0x9e00b604 ; unknown opcode/data
0x01c03480:    lhu	$a3, -0x27e0($t8)
0x01c03484:    lbu	$a1, -0x6efa($zero)
0x01c03488:    .word	0x6304ef00 ; unknown opcode/data
0x01c0348c:    lb	$zero, 0x5574($t6)
0x01c03490:    lb	$zero, 0x5c5f($t6)
0x01c03494:    lb	$zero, 0x5c60($t6)
0x01c03498:    lb	$zero, 0x5c61($t6)
0x01c0349c:    .word	0x6aff63fc ; unknown opcode/data
0x01c034a0:    .word	0xd1066207 ; unknown opcode/data
0x01c034a4:    swc2	$12, -0x2ffb($s4)
0x01c034a8:    .word	0x9c60b424 ; unknown opcode/data
0x01c034ac:    lwr	$zero, 0x6d00($t9)
0x01c034b0:    sw	$zero, -0x4bdd($v1)
0x01c034b4:    .word	0x6e1ff7e7 ; unknown opcode/data
0x01c034b8:    pref	0, -0x1434($v1)
0x01c034bc:    .word	0xf0102a04 ; unknown opcode/data
0x01c034c0:    .word	0xedab6d00 ; unknown opcode/data
0x01c034c4:    .word	0x7201101a ; unknown opcode/data
0x01c034c8:    .word	0xf0086105 ; unknown opcode/data
0x01c034cc:    swc2	$13, 0x6d00($sp)
0x01c034d0:    beq	$zero, $s3, 0x1bf6654
0x01c034d4:    .word	0x61087202 ; unknown opcode/data
0x01c034d8:    .word	0x6f00f010 ; unknown opcode/data
0x01c034dc:    swc2	$13, -0x1515($s3)
0x01c034e0:    .word	0xf004cc40 ; unknown opcode/data
0x01c034e4:    beq	$zero, $t1, 0x1c1e8e8
0x01c034e8:    .word	0x61077203 ; unknown opcode/data
0x01c034ec:    .word	0x6e00f008 ; unknown opcode/data
0x01c034f0:    swc2	$13, -0x1735($v1)
0x01c034f4:    .word	0xf002cc00 ; unknown opcode/data
0x01c034f8:    .word	0xb4126d00 ; unknown opcode/data
0x01c034fc:    .word	0x681ff7ff ; unknown opcode/data
0x01c03500:    swc2	$12, -0x53a0($a1)
0x01c03504:    slti	$v1, $t8, -0x14f4
0x01c03508:    tgeiu	$s4, 0x1a03
0x01c0350c:    .word	0xb70c6500 ; unknown opcode/data
0x01c03510:    .word	0x1a03afa0 ; unknown opcode/data
0x01c03514:    .word	0x6c011543 ; unknown opcode/data
0x01c03518:    swl	$zero, -0x4df6($s5)
0x01c0351c:    addiu	$v1, $t0, -0x12f4
0x01c03520:    tgei	$s4, 0x1a03
0x01c03524:    .word	0xb6056500 ; unknown opcode/data
0x01c03528:    .word	0x6a019e00 ; unknown opcode/data
0x01c0352c:    lhu	$a3, -0x27e0($t8)
0x01c03530:    lbu	$a1, -0x6efa($zero)
0x01c03534:    .word	0x6304ef00 ; unknown opcode/data
0x01c03538:    lb	$zero, 0x5574($t6)
0x01c0353c:    lb	$zero, 0x59b8($t6)
0x01c03540:    lb	$zero, 0x59a0($t6)
0x01c03544:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c03548:    .word	0x620563fd ; unknown opcode/data
0x01c0354c:    .word	0x03cd1a03 ; unknown opcode/data
0x01c03550:    lhu	$a1, -0x12b4($t8)
0x01c03554:    .word	0xef006a01 ; unknown opcode/data
0x01c03558:    .word	0x65006303 ; unknown opcode/data
0x01c0355c:    .word	0xd10863fb ; unknown opcode/data
0x01c03560:    .word	0xd0076209 ; unknown opcode/data
0x01c03564:    lwr	$zero, -0x4eef($t3)
0x01c03568:    lwr	$zero, 0x6dff($fp)
0x01c0356c:    .word	0xb010ed8c ; unknown opcode/data
0x01c03570:    .word	0x6f07a840 ; unknown opcode/data
0x01c03574:    .word	0x4fc0edec ; unknown opcode/data
0x01c03578:    ori	$t4, $t5, 0xef4c
0x01c0357c:    sdc1	$f31, -0x1213($ra)
0x01c03580:    .word	0xed8c6c1f ; unknown opcode/data
0x01c03584:    lwc2	$0, 0x6c05($a1)
0x01c03588:    jal	0x544680c
0x01c0358c:    swl	$zero, -0x29fc($a1)
0x01c03590:    jal	0x544680c
0x01c03594:    lwr	$zero, 0x6c0a($t2)
0x01c03598:    ldc2	$0, -0x6cfc($s3)
0x01c0359c:    lbu	$t0, -0x68f7($t0)
0x01c035a0:    .word	0xef009007 ; unknown opcode/data
0x01c035a4:    .word	0x65006305 ; unknown opcode/data
0x01c035a8:    lb	$zero, 0x5574($t6)
0x01c035ac:    lb	$zero, 0x59aa($t6)
0x01c035b0:    .word	0xd10863fb ; unknown opcode/data
0x01c035b4:    .word	0xd0076209 ; unknown opcode/data
0x01c035b8:    lwr	$zero, -0x4eef($t3)
0x01c035bc:    lwr	$zero, 0x6dff($fp)
0x01c035c0:    .word	0xb010ed8c ; unknown opcode/data
0x01c035c4:    .word	0x6f07a840 ; unknown opcode/data
0x01c035c8:    sdc1	$f31, -0x1214($s1)
0x01c035cc:    .word	0xef4c4f18 ; unknown opcode/data
0x01c035d0:    .word	0xeded35b8 ; unknown opcode/data
0x01c035d4:    .word	0x6c1ff7ff ; unknown opcode/data
0x01c035d8:    .word	0x6c05ed8c ; unknown opcode/data
0x01c035dc:    .word	0x1a03c8a0 ; unknown opcode/data
0x01c035e0:    ldc1	$f4, 0xd51($s0)
0x01c035e4:    .word	0x1a03a8a0 ; unknown opcode/data
0x01c035e8:    .word	0x6c0a0d51 ; unknown opcode/data
0x01c035ec:    lbu	$a0, -0x66c0($t8)
0x01c035f0:    lhu	$t1, -0x25a0($t8)
0x01c035f4:    lbu	$a3, -0x6ef8($zero)
0x01c035f8:    .word	0x6305ef00 ; unknown opcode/data
0x01c035fc:    lb	$zero, 0x5574($t6)
0x01c03600:    lb	$zero, 0x59aa($t6)
0x01c03604:    .word	0xf09263fd ; unknown opcode/data
0x01c03608:    .word	0x62056d0c ; unknown opcode/data
0x01c0360c:    .word	0x03cd1a03 ; unknown opcode/data
0x01c03610:    .word	0xf0826c2d ; unknown opcode/data
0x01c03614:    .word	0x1a036d0e ; unknown opcode/data
0x01c03618:    .word	0x6c2e03cd ; unknown opcode/data
0x01c0361c:    sb	$zero, -0x4cf0($sp)
0x01c03620:    swl	$zero, -0x4cf0($gp)
0x01c03624:    .word	0xed4c6a0f ; unknown opcode/data
0x01c03628:    .word	0x4a10f0fe ; unknown opcode/data
0x01c0362c:    ori	$zero, $t5, 0xea8c
0x01c03630:    .word	0x6f00ed4d ; unknown opcode/data
0x01c03634:    .word	0xb20db60c ; unknown opcode/data
0x01c03638:    sb	$zero, -0x3920($s7)
0x01c0363c:    .word	0x6c1ff7e1 ; unknown opcode/data
0x01c03640:    .word	0xed8c36e0 ; unknown opcode/data
0x01c03644:    .word	0xed8d34d0 ; unknown opcode/data
0x01c03648:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c0364c:    lwc2	$0, -0x12b4($sp)
0x01c03650:    .word	0x03cd1a03 ; unknown opcode/data
0x01c03654:    lhu	$a1, 0x6c2f($t8)
0x01c03658:    .word	0x6303ef00 ; unknown opcode/data
0x01c0365c:    lb	$zero, 0x5c74($t6)
0x01c03660:    lb	$zero, 0x5578($t6)
0x01c03664:    lb	$zero, 0x5c7c($t6)
0x01c03668:    lb	$zero, 0x5c70($t6)
0x01c0366c:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c03670:    .word	0x620563fd ; unknown opcode/data
0x01c03674:    .word	0x03cd1a03 ; unknown opcode/data
0x01c03678:    lhu	$a1, -0x12b4($t8)
0x01c0367c:    .word	0xef006a01 ; unknown opcode/data
0x01c03680:    .word	0x65006303 ; unknown opcode/data
0x01c03684:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c03688:    .word	0x620563fd ; unknown opcode/data
0x01c0368c:    .word	0x03cd1a03 ; unknown opcode/data
0x01c03690:    lhu	$a1, -0x12b4($t8)
0x01c03694:    .word	0x6303ef00 ; unknown opcode/data
0x01c03698:    .word	0xd00563fc ; unknown opcode/data
0x01c0369c:    lwr	$zero, -0x4feb($v1)
0x01c036a0:    .word	0xd1066207 ; unknown opcode/data
0x01c036a4:    .word	0xb2149b20 ; unknown opcode/data
0x01c036a8:    sdc1	$f31, -0x5560($ra)
0x01c036ac:    .word	0xed8c6c1c ; unknown opcode/data
0x01c036b0:    .word	0x1a03caa0 ; unknown opcode/data
0x01c036b4:    .word	0x6c270da1 ; unknown opcode/data
0x01c036b8:    sw	$zero, -0x4bf0($a3)
0x01c036bc:    .word	0xedab6d1d ; unknown opcode/data
0x01c036c0:    .word	0x6e1cedec ; unknown opcode/data
0x01c036c4:    sdc1	$f31, -0x1233($a3)
0x01c036c8:    .word	0xedcc4e03 ; unknown opcode/data
0x01c036cc:    .word	0x4e01f600 ; unknown opcode/data
0x01c036d0:    sdc1	$f31, -0x1233($ra)
0x01c036d4:    .word	0xed6c6b1f ; unknown opcode/data
0x01c036d8:    .word	0x1a03cca0 ; unknown opcode/data
0x01c036dc:    .word	0x6c410da1 ; unknown opcode/data
0x01c036e0:    ldc2	$0, -0x67c0($s1)
0x01c036e4:    lbu	$a2, -0x68f9($t0)
0x01c036e8:    .word	0xef009005 ; unknown opcode/data
0x01c036ec:    .word	0x65006304 ; unknown opcode/data
0x01c036f0:    lb	$zero, 0x5574($t6)
0x01c036f4:    lb	$zero, 0x59a4($t6)
0x01c036f8:    lb	$zero, 0x59a6($t6)
0x01c036fc:    .word	0xb21a63fb ; unknown opcode/data
0x01c03700:    .word	0xd1086209 ; unknown opcode/data
0x01c03704:    sc	$t9, -0x2ff9($s4)
0x01c03708:    .word	0x9c60b418 ; unknown opcode/data
0x01c0370c:    lwr	$zero, -0x3960($t9)
0x01c03710:    sb	$zero, -0x5dfe($s3)
0x01c03714:    swc2	$3, -0x5dbf($v0)
0x01c03718:    .word	0x67026001 ; unknown opcode/data
0x01c0371c:    .word	0x6001e863 ; unknown opcode/data
0x01c03720:    .word	0xb2136703 ; unknown opcode/data
0x01c03724:    .word	0xed0ea2a0 ; unknown opcode/data
0x01c03728:    .word	0xb7122515 ; unknown opcode/data
0x01c0372c:    sb	$zero, -0x18f3($gp)
0x01c03730:    .word	0x6f1ff7e1 ; unknown opcode/data
0x01c03734:    .word	0xb4103580 ; unknown opcode/data
0x01c03738:    ori	$s0, $t5, 0xacc0
0x01c0373c:    .word	0xededefcc ; unknown opcode/data
0x01c03740:    .word	0x6b1ff7ff ; unknown opcode/data
0x01c03744:    pref	0, -0x1294($a1)
0x01c03748:    .word	0x1a036c2f ; unknown opcode/data
0x01c0374c:    .word	0xd2040da1 ; unknown opcode/data
0x01c03750:    lwc1	$f0, -0x68fc($t8)
0x01c03754:    lwr	$zero, -0x4dfb($s0)
0x01c03758:    lhu	$t1, -0x27e0($t8)
0x01c0375c:    lbu	$a3, -0x6ef8($zero)
0x01c03760:    .word	0x6305ef00 ; unknown opcode/data
0x01c03764:    lb	$zero, 0x5c78($t6)
0x01c03768:    lb	$zero, 0x5574($t6)
0x01c0376c:    lb	$zero, 0x5c7c($t6)
0x01c03770:    lb	$zero, 0x5c70($t6)
0x01c03774:    lb	$zero, 0x5578($t6)
0x01c03778:    .word	0xd00563fc ; unknown opcode/data
0x01c0377c:    lwr	$zero, -0x4ff1($v0)
0x01c03780:    .word	0xd1066207 ; unknown opcode/data
0x01c03784:    lwr	$zero, 0x6dff($s1)
0x01c03788:    .word	0xb30ded8c ; unknown opcode/data
0x01c0378c:    .word	0x6e07abe0 ; unknown opcode/data
0x01c03790:    .word	0x4ec0edcc ; unknown opcode/data
0x01c03794:    ori	$t4, $t5, 0xeeec
0x01c03798:    sdc1	$f31, -0x1233($ra)
0x01c0379c:    .word	0xed8c6c1f ; unknown opcode/data
0x01c037a0:    .word	0x1a036c06 ; unknown opcode/data
0x01c037a4:    lwc2	$0, 0xda1($sp)
0x01c037a8:    ldc2	$0, -0x67c0($s1)
0x01c037ac:    lbu	$a2, -0x68f9($t0)
0x01c037b0:    .word	0xef009005 ; unknown opcode/data
0x01c037b4:    .word	0x65006304 ; unknown opcode/data
0x01c037b8:    lb	$zero, 0x5574($t6)
0x01c037bc:    lb	$zero, 0x59c4($t6)
0x01c037c0:    .word	0x63fa6aff ; unknown opcode/data
0x01c037c4:    .word	0x5e02eaac ; unknown opcode/data
0x01c037c8:    .word	0xd009d10a ; unknown opcode/data
0x01c037cc:    .word	0x6704620b ; unknown opcode/data
0x01c037d0:    ldc1	$f15, 0x6726($t8)
0x01c037d4:    .word	0x6104d204 ; unknown opcode/data
0x01c037d8:    .word	0x1a03b453 ; unknown opcode/data
0x01c037dc:    .word	0x65000683 ; unknown opcode/data
0x01c037e0:    andi	$v0, $gp, 0x3402
0x01c037e4:    .word	0x60047305 ; unknown opcode/data
0x01c037e8:    .word	0x1a03b44f ; unknown opcode/data
0x01c037ec:    .word	0x65000683 ; unknown opcode/data
0x01c037f0:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c037f4:    .word	0xf004ea0c ; unknown opcode/data
0x01c037f8:    .word	0x61055a00 ; unknown opcode/data
0x01c037fc:    .word	0x1a03b44a ; unknown opcode/data
0x01c03800:    .word	0xd2060683 ; unknown opcode/data
0x01c03804:    .word	0xb5499206 ; unknown opcode/data
0x01c03808:    addiu	$a2, $t0, -0x12b4
0x01c0380c:    .word	0xb7486b11 ; unknown opcode/data
0x01c03810:    .word	0xee4cee6b ; unknown opcode/data
0x01c03814:    swc2	$13, -0x1714($a2)
0x01c03818:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c0381c:    swc2	$12, -0x4bbb($s0)
0x01c03820:    addi	$v0, $s0, -0x1574
0x01c03824:    swc2	$13, -0x4abc($a1)
0x01c03828:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c0382c:    addi	$s4, $s3, -0x15f4
0x01c03830:    lwr	$zero, -0x4fbe($a0)
0x01c03834:    .word	0x9c6067a2 ; unknown opcode/data
0x01c03838:    .word	0xd305652c ; unknown opcode/data
0x01c0383c:    swc2	$24, 0x6f34($t7)
0x01c03840:    .word	0x6c00b63f ; unknown opcode/data
0x01c03844:    sc	$t5, -0x17ee($a2)
0x01c03848:    .word	0x67c56f01 ; unknown opcode/data
0x01c0384c:    addiu	$fp, $s0, -0x1114
0x01c03850:    lbu	$a0, -0x6440($zero)
0x01c03854:    addi	$t1, $zero, 0x650e
0x01c03858:    .word	0xece42603 ; unknown opcode/data
0x01c0385c:    swc2	$12, -0x1011($s7)
0x01c03860:    .word	0x6708960f ; unknown opcode/data
0x01c03864:    ldc2	$0, -0x11f3($fp)
0x01c03868:    lbu	$t7, 0x1011($zero)
0x01c0386c:    .word	0x6708ee0f ; unknown opcode/data
0x01c03870:    ldc2	$0, -0x11f4($fp)
0x01c03874:    .word	0x67c7260b ; unknown opcode/data
0x01c03878:    .word	0xefcfecc4 ; unknown opcode/data
0x01c0387c:    andi	$zero, $a3, 0xef4c
0x01c03880:    andi	$v1, $s6, 0x3600
0x01c03884:    sdc1	$f31, 0x3243($ra)
0x01c03888:    swc2	$12, 0x6f1f($s7)
0x01c0388c:    .word	0x4b0435a6 ; unknown opcode/data
0x01c03890:    .word	0x4c012502 ; unknown opcode/data
0x01c03894:    slti	$a0, $s0, 0x17d9
0x01c03898:    .word	0x67299505 ; unknown opcode/data
0x01c0389c:    beq	$at, $gp, 0x1bf9f20
0x01c038a0:    .word	0xb6289004 ; unknown opcode/data
0x01c038a4:    .word	0xb4283324 ; unknown opcode/data
0x01c038a8:    swc1	$f25, 0x200e($s3)
0x01c038ac:    .word	0xed4faee0 ; unknown opcode/data
0x01c038b0:    .word	0xec4cedec ; unknown opcode/data
0x01c038b4:    addiu	$s3, $zero, -0x3160
0x01c038b8:    swc1	$f13, -0x4adc($t3)
0x01c038bc:    .word	0x6c03a300 ; unknown opcode/data
0x01c038c0:    .word	0xec0cec8b ; unknown opcode/data
0x01c038c4:    swc1	$f25, 0x100b($s3)
0x01c038c8:    .word	0xec4caee0 ; unknown opcode/data
0x01c038cc:    pref	0, -0x10b3($s7)
0x01c038d0:    .word	0xb41e2406 ; unknown opcode/data
0x01c038d4:    sb	$zero, -0x1b93($t8)
0x01c038d8:    .word	0xec0d6c02 ; unknown opcode/data
0x01c038dc:    .word	0x7101c380 ; unknown opcode/data
0x01c038e0:    .word	0x61016800 ; unknown opcode/data
0x01c038e4:    .word	0xb51a6805 ; unknown opcode/data
0x01c038e8:    addi	$s2, $t8, -0x5aa0
0x01c038ec:    andi	$a0, $t1, 0xb415
0x01c038f0:    sw	$zero, -0x1bc7($s5)
0x01c038f4:    .word	0x1a034083 ; unknown opcode/data
0x01c038f8:    .word	0xd2060da1 ; unknown opcode/data
0x01c038fc:    lbu	$a2, -0x48ee($s0)
0x01c03900:    addiu	$a2, $t8, -0x10b4
0x01c03904:    sc	$a1, -0x4cef($t9)
0x01c03908:    .word	0x1a03a9a0 ; unknown opcode/data
0x01c0390c:    .word	0x40840da1 ; unknown opcode/data
0x01c03910:    .word	0x9f00b70a ; unknown opcode/data
0x01c03914:    ldc2	$0, -0x6afb($a1)
0x01c03918:    lbu	$t2, -0x68f5($t0)
0x01c0391c:    .word	0xef009009 ; unknown opcode/data
0x01c03920:    .word	0x65006306 ; unknown opcode/data
0x01c03924:    lb	$zero, 0x58f0($t6)
0x01c03928:    .word	0x00050010 ; unknown opcode/data
0x01c0392c:    .word	0xffff0000 ; unknown opcode/data
0x01c03930:    .word	0x00050008 ; unknown opcode/data
0x01c03934:    sll	$zero, $a1, 0x10
0x01c03938:    lb	$zero, 0x5574($t6)
0x01c0393c:    lb	$zero, 0x5c80($t6)
0x01c03940:    lb	$zero, 0x59c0($t6)
0x01c03944:    sllv	$zero, $a1, $zero
0x01c03948:    lb	$zero, 0x59bc($t6)
0x01c0394c:    lb	$zero, 0x5c5e($t6)
0x01c03950:    .word	0xed8c6dff ; unknown opcode/data
0x01c03954:    .word	0xb406b705 ; unknown opcode/data
0x01c03958:    .word	0x620563fd ; unknown opcode/data
0x01c0395c:    jal	0x7c0680c
0x01c03960:    lhu	$a1, 0x6e00($t8)
0x01c03964:    .word	0x6303ef00 ; unknown opcode/data
0x01c03968:    lb	$zero, ($zero)
0x01c0396c:    sll	$v0, $a1, 0
0x01c03970:    .word	0xd00b63f9 ; unknown opcode/data
0x01c03974:    .word	0x6d0c6705 ; unknown opcode/data
0x01c03978:    .word	0xecb8d10c ; unknown opcode/data
0x01c0397c:    .word	0xb2df620d ; unknown opcode/data
0x01c03980:    .word	0x67249a40 ; unknown opcode/data
0x01c03984:    sc	$t5, -0x13ee($s4)
0x01c03988:    .word	0x5b079b7c ; unknown opcode/data
0x01c0398c:    .word	0x6018f180 ; unknown opcode/data
0x01c03990:    ori	$a0, $t3, 0xf04
0x01c03994:    lw	$zero, -0x184f($v1)
0x01c03998:    .word	0xee00e779 ; unknown opcode/data
0x01c0399c:    .word	0x65006500 ; unknown opcode/data
0x01c039a0:    .word	0x000f0329 ; unknown opcode/data
0x01c039a4:    mult	$t9, $at
0x01c039a8:    .word	0x00cd0035 ; unknown opcode/data
0x01c039ac:    .word	0x58080299 ; unknown opcode/data
0x01c039b0:    .word	0x68076101 ; unknown opcode/data
0x01c039b4:    .word	0x6c02e209 ; unknown opcode/data
0x01c039b8:    sb	$s0, -0xf20($s5)
0x01c039bc:    .word	0x58081007 ; unknown opcode/data
0x01c039c0:    .word	0x68076101 ; unknown opcode/data
0x01c039c4:    .word	0xf0e0e219 ; unknown opcode/data
0x01c039c8:    .word	0x6c03a6b8 ; unknown opcode/data
0x01c039cc:    bgezal	$s3, 0x1c0a1dc
0x01c039d0:    beq	$t3, $k0, 0x1c1cdd4
0x01c039d4:    swc2	$24, 0x6d0c($t5)
0x01c039d8:    sc	$s1, -0x14ee($s3)
0x01c039dc:    sw	$s6, -0xfa0($a3)
0x01c039e0:    .word	0xb4c72f04 ; unknown opcode/data
0x01c039e4:    bgezl	$s4, 0x1c0a1f4
0x01c039e8:    .word	0x6e0c6500 ; unknown opcode/data
0x01c039ec:    swc2	$24, -0x483d($t6)
0x01c039f0:    swc2	$18, -0x6080($s0)
0x01c039f4:    .word	0xf060e44d ; unknown opcode/data
0x01c039f8:    .word	0x7205ab56 ; unknown opcode/data
0x01c039fc:    .word	0x67706122 ; unknown opcode/data
0x01c03a00:    .word	0x6b012001 ; unknown opcode/data
0x01c03a04:    swc2	$24, 0x6e0c($t6)
0x01c03a08:    .word	0x4f0741e7 ; unknown opcode/data
0x01c03a0c:    .word	0x6a01ed12 ; unknown opcode/data
0x01c03a10:    .word	0xef44e4b1 ; unknown opcode/data
0x01c03a14:    .word	0x67a39c9d ; unknown opcode/data
0x01c03a18:    .word	0x6e0067e2 ; unknown opcode/data
0x01c03a1c:    .word	0x1a03d209 ; unknown opcode/data
0x01c03a20:    .word	0xd3050df0 ; unknown opcode/data
0x01c03a24:    lbu	$t1, 0x7108($s0)
0x01c03a28:    .word	0xf1409305 ; unknown opcode/data
0x01c03a2c:    .word	0xb5b3610d ; unknown opcode/data
0x01c03a30:    .word	0x6e019d80 ; unknown opcode/data
0x01c03a34:    .word	0x9c964c7c ; unknown opcode/data
0x01c03a38:    .word	0x1a0367a3 ; unknown opcode/data
0x01c03a3c:    .word	0x67e20df0 ; unknown opcode/data
0x01c03a40:    .word	0x59081150 ; unknown opcode/data
0x01c03a44:    .word	0x6e01600f ; unknown opcode/data
0x01c03a48:    .word	0x6ff6e9c4 ; unknown opcode/data
0x01c03a4c:    addiu	$t2, $s0, -0x1114
0x01c03a50:    slti	$a0, $zero, -0x6463
0x01c03a54:    teqi	$s4, 0x1a03
0x01c03a58:    beq	$t1, $s6, 0x1c1ce5c
0x01c03a5c:    .word	0x068d1a03 ; unknown opcode/data
0x01c03a60:    beq	$t1, $s2, 0x1c1ce64
0x01c03a64:    .word	0xf1207201 ; unknown opcode/data
0x01c03a68:    beq	$t1, $t6, 0x1c1be98
0x01c03a6c:    .word	0x60637101 ; unknown opcode/data
0x01c03a70:    .word	0x416c2105 ; unknown opcode/data
0x01c03a74:    .word	0xf1205b04 ; unknown opcode/data
0x01c03a78:    beq	$v0, $sp, 0x1c1ba88
0x01c03a7c:    .word	0x9d80b5a1 ; unknown opcode/data
0x01c03a80:    .word	0xd2049c40 ; unknown opcode/data
0x01c03a84:    slti	$t6, $zero, -0x4b60
0x01c03a88:    .word	0x6b41a441 ; unknown opcode/data
0x01c03a8c:    .word	0xef6b6e7f ; unknown opcode/data
0x01c03a90:    .word	0xeeecee4c ; unknown opcode/data
0x01c03a94:    .word	0xeeec4f20 ; unknown opcode/data
0x01c03a98:    .word	0xeeec4f10 ; unknown opcode/data
0x01c03a9c:    tgeiu	$s4, 0x1a03
0x01c03aa0:    beq	$at, $t2, 0x1bf4da8
0x01c03aa4:    .word	0x6d80a461 ; unknown opcode/data
0x01c03aa8:    swc2	$13, -0x1555($k0)
0x01c03aac:    swc2	$13, 0x6f40($ra)
0x01c03ab0:    swc2	$13, 0x6e20($fp)
0x01c03ab4:    swc2	$13, 0x6d10($sp)
0x01c03ab8:    lwc1	$f1, 0x7001($v1)
0x01c03abc:    .word	0x70026005 ; unknown opcode/data
0x01c03ac0:    .word	0x7003600a ; unknown opcode/data
0x01c03ac4:    beq	$zero, $s4, 0x1c1bae8
0x01c03ac8:    sb	$at, -0x4c70($gp)
0x01c03acc:    swc2	$13, -0x1573($s7)
0x01c03ad0:    swc2	$13, -0x1533($s5)
0x01c03ad4:    .word	0xb38d100b ; unknown opcode/data
0x01c03ad8:    .word	0x6a7fa3a1 ; unknown opcode/data
0x01c03adc:    .word	0xeeeb6f41 ; unknown opcode/data
0x01c03ae0:    swc2	$12, -0x1554($s6)
0x01c03ae4:    swc2	$12, 0x4e20($s6)
0x01c03ae8:    swc2	$12, 0x4e10($s6)
0x01c03aec:    beq	$zero, $a0, 0x1bf47f4
0x01c03af0:    .word	0x1a03b483 ; unknown opcode/data
0x01c03af4:    .word	0x65000683 ; unknown opcode/data
0x01c03af8:    sw	$zero, -0x497c($s5)
0x01c03afc:    .word	0x1a036c07 ; unknown opcode/data
0x01c03b00:    ldc1	$f5, 0xd9b($s0)
0x01c03b04:    .word	0x6c0c9305 ; unknown opcode/data
0x01c03b08:    jal	0x66c680c
0x01c03b0c:    .word	0xb27eaba0 ; unknown opcode/data
0x01c03b10:    .word	0x1a03aaa0 ; unknown opcode/data
0x01c03b14:    .word	0x6c020d9b ; unknown opcode/data
0x01c03b18:    .word	0xb57d2009 ; unknown opcode/data
0x01c03b1c:    .word	0xf018ad80 ; unknown opcode/data
0x01c03b20:    .word	0xecec6f00 ; unknown opcode/data
0x01c03b24:    .word	0x1a032403 ; unknown opcode/data
0x01c03b28:    .word	0x65000688 ; unknown opcode/data
0x01c03b2c:    .word	0x9e40b675 ; unknown opcode/data
0x01c03b30:    ldc2	$0, -0x6cfc($s3)
0x01c03b34:    .word	0x580810d6 ; unknown opcode/data
0x01c03b38:    .word	0x68076101 ; unknown opcode/data
0x01c03b3c:    .word	0xf0e0e21d ; unknown opcode/data
0x01c03b40:    .word	0x7104a790 ; unknown opcode/data
0x01c03b44:    .word	0x610b3296 ; unknown opcode/data
0x01c03b48:    .word	0x6c00f1c0 ; unknown opcode/data
0x01c03b4c:    .word	0x6d016b02 ; unknown opcode/data
0x01c03b50:    andi	$t8, $s2, 0xd404
0x01c03b54:    .word	0x650d652b ; unknown opcode/data
0x01c03b58:    .word	0x4c00f648 ; unknown opcode/data
0x01c03b5c:    .word	0x7105102f ; unknown opcode/data
0x01c03b60:    .word	0x6e38610b ; unknown opcode/data
0x01c03b64:    .word	0x6f03d604 ; unknown opcode/data
0x01c03b68:    .word	0xf3c46c02 ; unknown opcode/data
0x01c03b6c:    andi	$t4, $s2, 0x4e08
0x01c03b70:    .word	0x650c652f ; unknown opcode/data
0x01c03b74:    beq	$at, $v1, 0x1c1d070
0x01c03b78:    .word	0x61037106 ; unknown opcode/data
0x01c03b7c:    ldc1	$f4, 0x6d07($t0)
0x01c03b80:    .word	0x67c21008 ; unknown opcode/data
0x01c03b84:    andi	$t8, $s2, 0x34cc
0x01c03b88:    .word	0xf1e0ea8d ; unknown opcode/data
0x01c03b8c:    swc2	$13, 0x6b1f($s6)
0x01c03b90:    .word	0x7106d304 ; unknown opcode/data
0x01c03b94:    .word	0x6d046107 ; unknown opcode/data
0x01c03b98:    .word	0x652d6f03 ; unknown opcode/data
0x01c03b9c:    .word	0xf202650f ; unknown opcode/data
0x01c03ba0:    beq	$zero, $t4, 0x1c1eba4
0x01c03ba4:    .word	0x60047107 ; unknown opcode/data
0x01c03ba8:    .word	0x652b6b01 ; unknown opcode/data
0x01c03bac:    beq	$zero, $v1, 0x1c1e7b0
0x01c03bb0:    .word	0x652e6e05 ; unknown opcode/data
0x01c03bb4:    .word	0x650b6b04 ; unknown opcode/data
0x01c03bb8:    .word	0x6c00f60f ; unknown opcode/data
0x01c03bbc:    .word	0x6548653c ; unknown opcode/data
0x01c03bc0:    .word	0x6c012002 ; unknown opcode/data
0x01c03bc4:    .word	0x6e01654c ; unknown opcode/data
0x01c03bc8:    .word	0x67e64167 ; unknown opcode/data
0x01c03bcc:    swc2	$4, 0x4b07($ra)
0x01c03bd0:    .word	0x6768b450 ; unknown opcode/data
0x01c03bd4:    .word	0xd20967aa ; unknown opcode/data
0x01c03bd8:    .word	0x6749d305 ; unknown opcode/data
0x01c03bdc:    .word	0xd2066779 ; unknown opcode/data
0x01c03be0:    .word	0x1a03d308 ; unknown opcode/data
0x01c03be4:    ldc1	$f7, 0xdf0($t0)
0x01c03be8:    lhu	$a1, 0x5801($zero)
0x01c03bec:    beq	$s0, $t2, 0x1c0a3fc
0x01c03bf0:    lhu	$a2, 0x67b8($t0)
0x01c03bf4:    .word	0x1a036785 ; unknown opcode/data
0x01c03bf8:    lhu	$a3, 0xcd5($t0)
0x01c03bfc:    .word	0x9f40b741 ; unknown opcode/data
0x01c03c00:    .word	0xb4459ac0 ; unknown opcode/data
0x01c03c04:    lbu	$t0, -0x6df7($t8)
0x01c03c08:    sw	$zero, 0x2804($a3)
0x01c03c0c:    pref	0, -0x1093($a3)
0x01c03c10:    .word	0x67e31008 ; unknown opcode/data
0x01c03c14:    sw	$zero, -0x6cfc($a1)
0x01c03c18:    swc2	$15, -0x1093($ra)
0x01c03c1c:    swc2	$13, -0x1454($k0)
0x01c03c20:    .word	0xb73dcc60 ; unknown opcode/data
0x01c03c24:    .word	0x6c3eafa0 ; unknown opcode/data
0x01c03c28:    jal	0x684680c
0x01c03c2c:    .word	0xb235d605 ; unknown opcode/data
0x01c03c30:    lhu	$a1, -0x6580($s0)
0x01c03c34:    beq	$v0, $t0, 0x1bfaf38
0x01c03c38:    .word	0x61015808 ; unknown opcode/data
0x01c03c3c:    .word	0xb6316807 ; unknown opcode/data
0x01c03c40:    sc	$t1, -0x6180($s0)
0x01c03c44:    .word	0xf0e09ca0 ; unknown opcode/data
0x01c03c48:    ldc1	$f4, -0x5d98($t0)
0x01c03c4c:    .word	0xb534b233 ; unknown opcode/data
0x01c03c50:    swl	$zero, 0x280b($s4)
0x01c03c54:    sh	$zero, 0x6f04($t3)
0x01c03c58:    lwc2	$0, -0x1073($s7)
0x01c03c5c:    .word	0xb3312318 ; unknown opcode/data
0x01c03c60:    swl	$zero, 0x6d0b($gp)
0x01c03c64:    beq	$zero, $s1, 0x1bfe714
0x01c03c68:    sdc1	$f1, -0x5540($t8)
0x01c03c6c:    andi	$s2, $k1, 0x6c05
0x01c03c70:    .word	0xefccef8b ; unknown opcode/data
0x01c03c74:    sh	$zero, 0x3360($t6)
0x01c03c78:    lwc2	$0, -0x1413($s3)
0x01c03c7c:    .word	0xb3292608 ; unknown opcode/data
0x01c03c80:    .word	0x6a0aabe0 ; unknown opcode/data
0x01c03c84:    swc2	$13, 0x6d06($s7)
0x01c03c88:    swc2	$12, -0x1355($s4)
0x01c03c8c:    .word	0xb323cb40 ; unknown opcode/data
0x01c03c90:    .word	0x1a03aba0 ; unknown opcode/data
0x01c03c94:    .word	0x6c1a0da1 ; unknown opcode/data
0x01c03c98:    sh	$zero, -0x49df($s2)
0x01c03c9c:    .word	0xec0b220c ; unknown opcode/data
0x01c03ca0:    sdc1	$f0, -0x13f3($fp)
0x01c03ca4:    .word	0x1a033482 ; unknown opcode/data
0x01c03ca8:    .word	0x65000686 ; unknown opcode/data
0x01c03cac:    sw	$zero, -0x48e3($sp)
0x01c03cb0:    jal	0x684680c
0x01c03cb4:    .word	0xb2136c27 ; unknown opcode/data
0x01c03cb8:    lhu	$a0, -0x6560($s0)
0x01c03cbc:    beq	$zero, $a0, 0x1bfb3c0
0x01c03cc0:    .word	0x1a03b40f ; unknown opcode/data
0x01c03cc4:    .word	0x65000683 ; unknown opcode/data
0x01c03cc8:    .word	0x610b7102 ; unknown opcode/data
0x01c03ccc:    slti	$v1, $zero, -0x4dea
0x01c03cd0:    .word	0x6c00c200 ; unknown opcode/data
0x01c03cd4:    .word	0x6b011003 ; unknown opcode/data
0x01c03cd8:    .word	0x6c01c260 ; unknown opcode/data
0x01c03cdc:    beq	$t7, $a3, 0x1c0a4ec
0x01c03ce0:    bc2f	$cc3, 0x1c1d0e4
0x01c03ce4:    .word	0xb4113728 ; unknown opcode/data
0x01c03ce8:    ldc2	$2, -0x1b1b($t0)
0x01c03cec:    lbu	$t4, -0x68f3($t0)
0x01c03cf0:    .word	0xef00900b ; unknown opcode/data
0x01c03cf4:    .word	0x65006307 ; unknown opcode/data
0x01c03cf8:    lb	$zero, 0x5ac0($t6)
0x01c03cfc:    lb	$zero, 0x58f0($t6)
0x01c03d00:    lb	$zero, 0x5574($t6)
0x01c03d04:    lb	$zero, 0x59a0($t6)
0x01c03d08:    lb	$zero, 0x59b4($t6)
0x01c03d0c:    lb	$zero, 0x59b8($t6)
0x01c03d10:    sllv	$zero, $a1, $zero
0x01c03d14:    lb	$zero, 0x59ac($t6)
0x01c03d18:    lb	$zero, 0x59ae($t6)
0x01c03d1c:    lb	$zero, 0x5c62($t6)
0x01c03d20:    lb	$zero, 0x59a4($t6)
0x01c03d24:    lb	$zero, 0x59b0($t6)
0x01c03d28:    lb	$zero, 0x5d3c($t6)
0x01c03d2c:    .word	0xd00b63f9 ; unknown opcode/data
0x01c03d30:    .word	0x68ff6e00 ; unknown opcode/data
0x01c03d34:    .word	0x620dd10c ; unknown opcode/data
0x01c03d38:    .word	0x6724e8ac ; unknown opcode/data
0x01c03d3c:    .word	0x0504d604 ; unknown opcode/data
0x01c03d40:    .word	0xdd40675f ; unknown opcode/data
0x01c03d44:    ori	$t0, $a0, 0xb36b
0x01c03d48:    .word	0x7106e389 ; unknown opcode/data
0x01c03d4c:    .word	0x610ada00 ; unknown opcode/data
0x01c03d50:    sdc1	$f0, -0x13f5($fp)
0x01c03d54:    .word	0xf01f3282 ; unknown opcode/data
0x01c03d58:    .word	0x6c046f1f ; unknown opcode/data
0x01c03d5c:    bne	$t2, $v1, 0x1c0a56c
0x01c03d60:    beq	$a0, $a0, 0x1bfdac0
0x01c03d64:    .word	0x614c7108 ; unknown opcode/data
0x01c03d68:    .word	0x6fffb463 ; unknown opcode/data
0x01c03d6c:    .word	0x6e0167b0 ; unknown opcode/data
0x01c03d70:    jal	0x7c0680c
0x01c03d74:    .word	0xb7614f01 ; unknown opcode/data
0x01c03d78:    .word	0x9ea09fc0 ; unknown opcode/data
0x01c03d7c:    .word	0xb360d506 ; unknown opcode/data
0x01c03d80:    ll	$zero, 0x5801($t8)
0x01c03d84:    .word	0x1a036c05 ; unknown opcode/data
0x01c03d88:    .word	0x67b8120a ; unknown opcode/data
0x01c03d8c:    addi	$a0, $zero, -0x4da3
0x01c03d90:    .word	0x6b10a282 ; unknown opcode/data
0x01c03d94:    beq	$zero, $a0, 0x1bfebcc
0x01c03d98:    .word	0x6b11a2a2 ; unknown opcode/data
0x01c03d9c:    swc2	$12, -0x1495($sp)
0x01c03da0:    .word	0xb258c262 ; unknown opcode/data
0x01c03da4:    .word	0x1a03aaa1 ; unknown opcode/data
0x01c03da8:    .word	0x6c090da1 ; unknown opcode/data
0x01c03dac:    lwr	$zero, -0x4dad($s6)
0x01c03db0:    .word	0xb5559706 ; unknown opcode/data
0x01c03db4:    addi	$t8, $zero, -0x2120
0x01c03db8:    lwr	$zero, -0x65a0($k1)
0x01c03dbc:    sh	$zero, 0x6c02($t7)
0x01c03dc0:    .word	0xec8b6e01 ; unknown opcode/data
0x01c03dc4:    .word	0xececee0c ; unknown opcode/data
0x01c03dc8:    lwc1	$f0, -0x1333($t4)
0x01c03dcc:    .word	0x6c02ada0 ; unknown opcode/data
0x01c03dd0:    .word	0x1a03d208 ; unknown opcode/data
0x01c03dd4:    .word	0xd3070da1 ; unknown opcode/data
0x01c03dd8:    lhu	$a3, -0x6cf8($t0)
0x01c03ddc:    .word	0xdca09b80 ; unknown opcode/data
0x01c03de0:    j	0x544680c
0x01c03de4:    beq	$v0, $v0, 0x1c1dc28
0x01c03de8:    .word	0xd2086c00 ; unknown opcode/data
0x01c03dec:    j	0x544680c
0x01c03df0:    lbu	$t0, -0x2af9($s0)
0x01c03df4:    .word	0x9d609aa0 ; unknown opcode/data
0x01c03df8:    .word	0x6c029507 ; unknown opcode/data
0x01c03dfc:    beq	$at, $t1, 0x1bed500
0x01c03e00:    .word	0x6134710a ; unknown opcode/data
0x01c03e04:    .word	0xb540b23d ; unknown opcode/data
0x01c03e08:    lwr	$zero, 0x2019($s3)
0x01c03e0c:    .word	0x6f019b60 ; unknown opcode/data
0x01c03e10:    ori	$a0, $s7, 0xef0c
0x01c03e14:    sh	$zero, 0x6c03($t7)
0x01c03e18:    .word	0xececec8b ; unknown opcode/data
0x01c03e1c:    lwc1	$f0, -0x1333($t4)
0x01c03e20:    .word	0x6c02ada0 ; unknown opcode/data
0x01c03e24:    .word	0x1a03d208 ; unknown opcode/data
0x01c03e28:    .word	0xd3070da1 ; unknown opcode/data
0x01c03e2c:    lhu	$a3, -0x68f8($s0)
0x01c03e30:    .word	0x67909f40 ; unknown opcode/data
0x01c03e34:    j	0x564680c
0x01c03e38:    beq	$zero, $t8, 0x1bfa93c
0x01c03e3c:    .word	0xd2086c00 ; unknown opcode/data
0x01c03e40:    j	0x564680c
0x01c03e44:    lbu	$t0, -0x2af9($s0)
0x01c03e48:    .word	0x9d609aa0 ; unknown opcode/data
0x01c03e4c:    .word	0x6c039507 ; unknown opcode/data
0x01c03e50:    .word	0xef8ba5c0 ; unknown opcode/data
0x01c03e54:    lwc1	$f0, -0x1034($t7)
0x01c03e58:    .word	0x6c02ada0 ; unknown opcode/data
0x01c03e5c:    .word	0x1a03d208 ; unknown opcode/data
0x01c03e60:    .word	0xd3070da1 ; unknown opcode/data
0x01c03e64:    lhu	$a3, -0x6bf8($s0)
0x01c03e68:    ldc2	$0, -0x63c0($s6)
0x01c03e6c:    lwr	$zero, -0x4cd9($k0)
0x01c03e70:    sc	$s1, 0x352c($s5)
0x01c03e74:    jalx	0x816b304
0x01c03e78:    .word	0x6a016126 ; unknown opcode/data
0x01c03e7c:    .word	0x9c80e944 ; unknown opcode/data
0x01c03e80:    .word	0x67b067e2 ; unknown opcode/data
0x01c03e84:    .word	0xd2086e00 ; unknown opcode/data
0x01c03e88:    jal	0x7c0680c
0x01c03e8c:    .word	0x7109d307 ; unknown opcode/data
0x01c03e90:    lbu	$a3, -0x6df8($t8)
0x01c03e94:    lwr	$zero, 0x6127($gp)
0x01c03e98:    .word	0xf040b31d ; unknown opcode/data
0x01c03e9c:    swc2	$12, -0x53d8($t3)
0x01c03ea0:    .word	0x9c922121 ; unknown opcode/data
0x01c03ea4:    .word	0x6e0167b0 ; unknown opcode/data
0x01c03ea8:    jal	0x7c0680c
0x01c03eac:    .word	0xb41967e2 ; unknown opcode/data
0x01c03eb0:    addiu	$a0, $t0, -0x5b60
0x01c03eb4:    .word	0x06671a03 ; unknown opcode/data
0x01c03eb8:    beq	$zero, $s4, 0x1c1dcfc
0x01c03ebc:    .word	0x1a032013 ; unknown opcode/data
0x01c03ec0:    .word	0x65000666 ; unknown opcode/data
0x01c03ec4:    .word	0x6765100f ; unknown opcode/data
0x01c03ec8:    addi	$v0, $zero, -0x5b7c
0x01c03ecc:    beq	$zero, $at, 0x1c0eeec
0x01c03ed0:    sc	$at, 0x2405($s3)
0x01c03ed4:    teqi	$s4, 0x1a03
0x01c03ed8:    beq	$zero, $a0, 0x1bea0dc
0x01c03edc:    .word	0x1a03e27d ; unknown opcode/data
0x01c03ee0:    .word	0x9f80068d ; unknown opcode/data
0x01c03ee4:    lbu	$t4, -0x68f3($t0)
0x01c03ee8:    .word	0xef00900b ; unknown opcode/data
0x01c03eec:    .word	0x65006307 ; unknown opcode/data
0x01c03ef0:    lb	$zero, 0x5d3c($t6)
0x01c03ef4:    sll	$zero, $a1, 0x10
0x01c03ef8:    lb	$zero, 0x5574($t6)
0x01c03efc:    lb	$zero, 0x5c6c($t6)
0x01c03f00:    lb	$zero, 0x59bc($t6)
0x01c03f04:    lb	$zero, 0x59a0($t6)
0x01c03f08:    lb	$zero, 0x5ac0($t6)
0x01c03f0c:    .word	0x00050008 ; unknown opcode/data
0x01c03f10:    lb	$zero, 0x5c5e($t6)
0x01c03f14:    .word	0xf0b063fd ; unknown opcode/data
0x01c03f18:    .word	0x62056d08 ; unknown opcode/data
0x01c03f1c:    .word	0x03cd1a03 ; unknown opcode/data
0x01c03f20:    .word	0x6d0a6c40 ; unknown opcode/data
0x01c03f24:    .word	0x03cd1a03 ; unknown opcode/data
0x01c03f28:    .word	0x1a036c42 ; unknown opcode/data
0x01c03f2c:    .word	0x6c1002c4 ; unknown opcode/data
0x01c03f30:    .word	0x1a036c42 ; unknown opcode/data
0x01c03f34:    .word	0x6d0003cd ; unknown opcode/data
0x01c03f38:    .word	0x6d00f0b0 ; unknown opcode/data
0x01c03f3c:    .word	0x03cd1a03 ; unknown opcode/data
0x01c03f40:    .word	0x1a036c40 ; unknown opcode/data
0x01c03f44:    .word	0x65000da6 ; unknown opcode/data
0x01c03f48:    .word	0xef009705 ; unknown opcode/data
0x01c03f4c:    .word	0x65006303 ; unknown opcode/data
0x01c03f50:    .word	0xd00563fc ; unknown opcode/data
0x01c03f54:    lwr	$zero, -0x4ff4($a1)
0x01c03f58:    .word	0xd1066207 ; unknown opcode/data
0x01c03f5c:    .word	0xed8f9d20 ; unknown opcode/data
0x01c03f60:    .word	0x9cc0b40a ; unknown opcode/data
0x01c03f64:    .word	0x6b1ff7ff ; unknown opcode/data
0x01c03f68:    .word	0xdca0edcc ; unknown opcode/data
0x01c03f6c:    .word	0x1a036c11 ; unknown opcode/data
0x01c03f70:    .word	0xed6c03cd ; unknown opcode/data
0x01c03f74:    ldc2	$0, -0x67c0($s1)
0x01c03f78:    lbu	$a2, -0x68f9($t0)
0x01c03f7c:    .word	0xef009005 ; unknown opcode/data
0x01c03f80:    .word	0x65006304 ; unknown opcode/data
0x01c03f84:    lb	$zero, 0x5574($t6)
0x01c03f88:    lb	$zero, 0x5c68($t6)
0x01c03f8c:    .word	0xd10863fb ; unknown opcode/data
0x01c03f90:    .word	0xd0076209 ; unknown opcode/data
0x01c03f94:    lwr	$zero, -0x4ef2($t2)
0x01c03f98:    lwr	$zero, 0x6764($s7)
0x01c03f9c:    lwr	$zero, -0x4ff3($a1)
0x01c03fa0:    swc2	$13, 0x6c11($sp)
0x01c03fa4:    .word	0x6d1ff7ff ; unknown opcode/data
0x01c03fa8:    ldc2	$0, -0x1294($v1)
0x01c03fac:    .word	0x03cd1a03 ; unknown opcode/data
0x01c03fb0:    lwr	$zero, -0x28fc($a1)
0x01c03fb4:    .word	0xeccb6e0d ; unknown opcode/data
0x01c03fb8:    ldc2	$0, -0x1274($a1)
0x01c03fbc:    lbu	$a0, -0x66a0($s0)
0x01c03fc0:    lhu	$t1, -0x24c0($t8)
0x01c03fc4:    lbu	$a3, -0x6ef8($zero)
0x01c03fc8:    .word	0x6305ef00 ; unknown opcode/data
0x01c03fcc:    lb	$zero, 0x5574($t6)
0x01c03fd0:    lb	$zero, 0x5c68($t6)
0x01c03fd4:    .word	0x63fab315 ; unknown opcode/data
0x01c03fd8:    .word	0xd10a9b40 ; unknown opcode/data
0x01c03fdc:    .word	0xd009620b ; unknown opcode/data
0x01c03fe0:    swc2	$12, 0x69ff($t4)
0x01c03fe4:    addi	$t1, $t0, -0x6600
0x01c03fe8:    sdc1	$f9, 0x6f00($a2)
0x01c03fec:    .word	0xb5106c0c ; unknown opcode/data
0x01c03ff0:    .word	0x1a0367c7 ; unknown opcode/data
0x01c03ff4:    ldc1	$f4, 0x66e($t8)
0x01c03ff8:    .word	0xb40d100f ; unknown opcode/data
0x01c03ffc:    .word	0x066f1a03 ; unknown opcode/data
0x01c04000:    .word	0xb20c6d00 ; unknown opcode/data
0x01c04004:    addiu	$t0, $zero, -0x5d80
0x01c04008:    .word	0x1a036c05 ; unknown opcode/data
0x01c0400c:    .word	0xd2060fe3 ; unknown opcode/data
0x01c04010:    lwc1	$f0, -0x49f7($s1)
0x01c04014:    lwc1	$f0, -0x6afa($t1)
0x01c04018:    lwr	$zero, -0x4cfc($t9)
0x01c0401c:    lhu	$t3, -0x2700($t8)
0x01c04020:    lbu	$t1, -0x6ef6($zero)
0x01c04024:    .word	0x6306ef00 ; unknown opcode/data
0x01c04028:    lb	$zero, 0x5574($t6)
0x01c0402c:    lb	$zero, 0x426d($t6)
0x01c04030:    lb	$zero, 0x5c5c($t6)
0x01c04034:    lb	$zero, 0x5c5d($t6)
0x01c04038:    .word	0xd00863fb ; unknown opcode/data
0x01c0403c:    .word	0xb0146209 ; unknown opcode/data
0x01c04040:    addi	$t7, $s0, -0x67c0
0x01c04044:    .word	0x1a03b313 ; unknown opcode/data
0x01c04048:    lwr	$zero, 0x68f($gp)
0x01c0404c:    .word	0x1a032206 ; unknown opcode/data
0x01c04050:    .word	0x6c000ff5 ; unknown opcode/data
0x01c04054:    .word	0x6c009840 ; unknown opcode/data
0x01c04058:    lwr	$zero, 0x1002($v0)
0x01c0405c:    swc2	$0, 0x6c01($s2)
0x01c04060:    .word	0x67bd6500 ; unknown opcode/data
0x01c04064:    .word	0x6c00b00b ; unknown opcode/data
0x01c04068:    lwc1	$f24, 0x6e01($t4)
0x01c0406c:    lwc1	$f21, -0x6780($t6)
0x01c04070:    lwc1	$f23, -0x3a2a($t6)
0x01c04074:    .word	0x0515f000 ; unknown opcode/data
0x01c04078:    bgezal	$s4, 0x1c0a888
0x01c0407c:    .word	0x1a036500 ; unknown opcode/data
0x01c04080:    lwr	$zero, 0x690($a0)
0x01c04084:    lbu	$t0, -0x68f7($zero)
0x01c04088:    .word	0x6305ef00 ; unknown opcode/data
0x01c0408c:    lb	$zero, 0x5c58($t6)
0x01c04090:    lb	$zero, 0x599c($t6)
0x01c04094:    .word	0xd00563fc ; unknown opcode/data
0x01c04098:    lwr	$zero, -0x4ff4($a1)
0x01c0409c:    .word	0xd1066207 ; unknown opcode/data
0x01c040a0:    .word	0xed8f9d20 ; unknown opcode/data
0x01c040a4:    .word	0x9cc0b40a ; unknown opcode/data
0x01c040a8:    .word	0x6b1ff7ff ; unknown opcode/data
0x01c040ac:    .word	0xdca0edcc ; unknown opcode/data
0x01c040b0:    .word	0x1a036c01 ; unknown opcode/data
0x01c040b4:    .word	0xed6c03cd ; unknown opcode/data
0x01c040b8:    ldc2	$0, -0x67c0($s1)
0x01c040bc:    lbu	$a2, -0x68f9($t0)
0x01c040c0:    .word	0xef009005 ; unknown opcode/data
0x01c040c4:    .word	0x65006304 ; unknown opcode/data
0x01c040c8:    lb	$zero, 0x5574($t6)
0x01c040cc:    lb	$zero, 0x5c64($t6)
0x01c040d0:    .word	0xd10863fb ; unknown opcode/data
0x01c040d4:    .word	0xd0076209 ; unknown opcode/data
0x01c040d8:    lwr	$zero, -0x4ef1($t2)
0x01c040dc:    lwr	$zero, 0x6764($s7)
0x01c040e0:    lwr	$zero, -0x4ff2($a1)
0x01c040e4:    swc2	$13, 0x6c01($sp)
0x01c040e8:    .word	0x6d1ff7ff ; unknown opcode/data
0x01c040ec:    ldc2	$0, -0x1294($v1)
0x01c040f0:    .word	0x03cd1a03 ; unknown opcode/data
0x01c040f4:    lwr	$zero, -0x28fc($a1)
0x01c040f8:    .word	0x6e01f423 ; unknown opcode/data
0x01c040fc:    .word	0xed8ceccb ; unknown opcode/data
0x01c04100:    lwr	$zero, -0x2760($t3)
0x01c04104:    ldc2	$0, -0x6dfc($k0)
0x01c04108:    lbu	$t0, -0x68f7($t0)
0x01c0410c:    .word	0xef009007 ; unknown opcode/data
0x01c04110:    .word	0x65006305 ; unknown opcode/data
0x01c04114:    lb	$zero, 0x5574($t6)
0x01c04118:    lb	$zero, 0x5c64($t6)
0x01c0411c:    .word	0x6b1ff1e0 ; unknown opcode/data
0x01c04120:    swc2	$12, 0x63fc($gp)
0x01c04124:    .word	0xb212d006 ; unknown opcode/data
0x01c04128:    andi	$zero, $zero, 0x3060
0x01c0412c:    swc2	$13, 0x6207($v0)
0x01c04130:    .word	0x03fd1a03 ; unknown opcode/data
0x01c04134:    addi	$gp, $s7, 0x6c00
0x01c04138:    .word	0x67b06c00 ; unknown opcode/data
0x01c0413c:    bgez	$zero, 0x1c0a94c
0x01c04140:    addi	$s6, $s7, 0x6e01
0x01c04144:    .word	0x03f91a03 ; unknown opcode/data
0x01c04148:    addi	$gp, $s7, 0x6c00
0x01c0414c:    .word	0x1a036c00 ; unknown opcode/data
0x01c04150:    .word	0x050414c1 ; unknown opcode/data
0x01c04154:    .word	0x60047201 ; unknown opcode/data
0x01c04158:    .word	0x1a03b406 ; unknown opcode/data
0x01c0415c:    .word	0x65000683 ; unknown opcode/data
0x01c04160:    .word	0x679d9707 ; unknown opcode/data
0x01c04164:    lbu	$a2, -0x53b8($zero)
0x01c04168:    .word	0x6304ef00 ; unknown opcode/data
0x01c0416c:    .word	0x02000000 ; unknown opcode/data
0x01c04170:    lb	$zero, 0x58f0($t6)
0x01c04174:    .word	0x6c1d63fd ; unknown opcode/data
0x01c04178:    .word	0x1a036205 ; unknown opcode/data
0x01c0417c:    .word	0xd0041047 ; unknown opcode/data
0x01c04180:    .word	0x6e01f300 ; unknown opcode/data
0x01c04184:    .word	0x6cffebcb ; unknown opcode/data
0x01c04188:    .word	0x4c01eb4c ; unknown opcode/data
0x01c0418c:    andi	$zero, $s3, 0xeb8d
0x01c04190:    andi	$v1, $a1, 0x3540
0x01c04194:    sdc1	$f31, 0x3503($ra)
0x01c04198:    .word	0xed0c681f ; unknown opcode/data
0x01c0419c:    .word	0x03cd1a03 ; unknown opcode/data
0x01c041a0:    .word	0x1a036c1d ; unknown opcode/data
0x01c041a4:    .word	0x6c1c1047 ; unknown opcode/data
0x01c041a8:    .word	0x6f01f700 ; unknown opcode/data
0x01c041ac:    .word	0x6c00f006 ; unknown opcode/data
0x01c041b0:    .word	0xec4deeeb ; unknown opcode/data
0x01c041b4:    .word	0xf201eccc ; unknown opcode/data
0x01c041b8:    .word	0xeccd4e01 ; unknown opcode/data
0x01c041bc:    andi	$zero, $s3, 0x3380
0x01c041c0:    ori	$v1, $t5, 0x3543
0x01c041c4:    .word	0x1a03ed0c ; unknown opcode/data
0x01c041c8:    .word	0x6c1c03cd ; unknown opcode/data
0x01c041cc:    lbu	$a0, -0x68fb($zero)
0x01c041d0:    .word	0x6303ef00 ; unknown opcode/data
0x01c041d4:    .word	0x620563fd ; unknown opcode/data
0x01c041d8:    jal	0x604680c
0x01c041dc:    .word	0x1a03d004 ; unknown opcode/data
0x01c041e0:    .word	0x6c070d6c ; unknown opcode/data
0x01c041e4:    jal	0x55c680c
0x01c041e8:    .word	0x68006c07 ; unknown opcode/data
0x01c041ec:    .word	0xdc00b40f ; unknown opcode/data
0x01c041f0:    .word	0x6c05f340 ; unknown opcode/data
0x01c041f4:    beq	$at, $s4, 0x1c0aa04
0x01c041f8:    .word	0xb30d6500 ; unknown opcode/data
0x01c041fc:    .word	0x1a036c03 ; unknown opcode/data
0x01c04200:    ldc2	$0, 0xfe3($t8)
0x01c04204:    swl	$zero, -0x4df5($s5)
0x01c04208:    .word	0x03cd1a03 ; unknown opcode/data
0x01c0420c:    .word	0x1a036c02 ; unknown opcode/data
0x01c04210:    .word	0x6500105d ; unknown opcode/data
0x01c04214:    jal	0xf14680c
0x01c04218:    .word	0x1a036500 ; unknown opcode/data
0x01c0421c:    .word	0x65001421 ; unknown opcode/data
0x01c04220:    lbu	$a0, -0x68fb($zero)
0x01c04224:    .word	0x6303ef00 ; unknown opcode/data
0x01c04228:    lb	$zero, 0x5c64($t6)
0x01c0422c:    lb	$zero, 0x5c68($t6)
0x01c04230:    lb	$zero, 0x59a0($t6)
0x01c04234:    .word	0xd00763fb ; unknown opcode/data
0x01c04238:    swc2	$12, 0x68ff($a0)
0x01c0423c:    .word	0xd1086209 ; unknown opcode/data
0x01c04240:    .word	0xb109280c ; unknown opcode/data
0x01c04244:    .word	0x9ea099c0 ; unknown opcode/data
0x01c04248:    .word	0x1a036c00 ; unknown opcode/data
0x01c0424c:    ldc1	$f4, 0x14a6($t0)
0x01c04250:    lwc1	$f0, -0x4bfa($zero)
0x01c04254:    lbu	$a0, -0x66c0($t8)
0x01c04258:    lhu	$t1, -0x25a0($t8)
0x01c0425c:    lbu	$a3, -0x6ef8($zero)
0x01c04260:    .word	0x6305ef00 ; unknown opcode/data
0x01c04264:    lb	$zero, 0x5574($t6)
0x01c04268:    lb	$zero, 0x5c5f($t6)
0x01c0426c:    .word	0xd10863fb ; unknown opcode/data
0x01c04270:    .word	0xd0076209 ; unknown opcode/data
0x01c04274:    sb	$zero, -0x4ee2($t2)
0x01c04278:    .word	0x1a032a34 ; unknown opcode/data
0x01c0427c:    .word	0x6c000d0d ; unknown opcode/data
0x01c04280:    slti	$t2, $s0, 0x6702
0x01c04284:    .word	0x1a03b41b ; unknown opcode/data
0x01c04288:    .word	0x6d00066f ; unknown opcode/data
0x01c0428c:    .word	0xd0046e00 ; unknown opcode/data
0x01c04290:    .word	0xb5186c20 ; unknown opcode/data
0x01c04294:    beq	$at, $v0, 0x1c1e230
0x01c04298:    beq	$v0, $a3, 0x1c0aaa8
0x01c0429c:    .word	0x6c006c11 ; unknown opcode/data
0x01c042a0:    beq	$a0, $t5, 0x1c0aab0
0x01c042a4:    .word	0x6b106702 ; unknown opcode/data
0x01c042a8:    swc2	$12, 0x6c01($t8)
0x01c042ac:    addi	$a2, $t8, -0x3e80
0x01c042b0:    jal	0xf8c680c
0x01c042b4:    .word	0x1a036c04 ; unknown opcode/data
0x01c042b8:    .word	0x6c0202c4 ; unknown opcode/data
0x01c042bc:    swc2	$12, 0x6a40($s0)
0x01c042c0:    .word	0x6e012207 ; unknown opcode/data
0x01c042c4:    lwc1	$f0, -0x4af4($t6)
0x01c042c8:    jal	0xf50680c
0x01c042cc:    beq	$zero, $t1, 0x1c1f2d4
0x01c042d0:    .word	0xf004d204 ; unknown opcode/data
0x01c042d4:    .word	0xb5096c00 ; unknown opcode/data
0x01c042d8:    .word	0x6f006e04 ; unknown opcode/data
0x01c042dc:    tnei	$s3, 0x1a03
0x01c042e0:    lhu	$t1, 0x6500($t8)
0x01c042e4:    lbu	$a3, -0x6ef8($zero)
0x01c042e8:    .word	0x6305ef00 ; unknown opcode/data
0x01c042ec:    lb	$zero, 0x5c5c($t6)
0x01c042f0:    lb	$zero, 0x426d($t6)
0x01c042f4:    lb	$zero, 0x5c5d($t6)
0x01c042f8:    lb	$zero, 0x42fd($t6)
0x01c042fc:    .word	0xd11263f6 ; unknown opcode/data
0x01c04300:    .word	0x6c006724 ; unknown opcode/data
0x01c04304:    .word	0x1a036213 ; unknown opcode/data
0x01c04308:    .word	0xd0110d0d ; unknown opcode/data
0x01c0430c:    .word	0x6c202a08 ; unknown opcode/data
0x01c04310:    .word	0x67d1b559 ; unknown opcode/data
0x01c04314:    .word	0x1a036f00 ; unknown opcode/data
0x01c04318:    .word	0xd204066e ; unknown opcode/data
0x01c0431c:    .word	0x680110a5 ; unknown opcode/data
0x01c04320:    swc2	$12, 0x6a00($at)
0x01c04324:    addi	$a0, $zero, -0x2df2
0x01c04328:    beq	$v0, $a3, 0x1c0ab38
0x01c0432c:    .word	0xd20e6c01 ; unknown opcode/data
0x01c04330:    swc2	$12, 0x6b02($t9)
0x01c04334:    .word	0xd30b6c00 ; unknown opcode/data
0x01c04338:    addi	$a0, $t8, -0x2bf3
0x01c0433c:    beq	$v0, $a3, 0x1c0ab4c
0x01c04340:    .word	0xd20d6c14 ; unknown opcode/data
0x01c04344:    beq	$v0, $a3, 0x1c0ab54
0x01c04348:    .word	0x6c006c11 ; unknown opcode/data
0x01c0434c:    beq	$a0, $t5, 0x1c0ab5c
0x01c04350:    .word	0x6d00d20c ; unknown opcode/data
0x01c04354:    addi	$t5, $at, -0x2af6
0x01c04358:    .word	0x6e80970e ; unknown opcode/data
0x01c0435c:    addiu	$t0, $s0, -0x1114
0x01c04360:    beq	$at, $s4, 0x1c0ab70
0x01c04364:    .word	0xb4456c20 ; unknown opcode/data
0x01c04368:    .word	0x6b02a440 ; unknown opcode/data
0x01c0436c:    slti	$v0, $s0, -0x2cf6
0x01c04370:    ldc1	$f10, 0x6d00($t0)
0x01c04374:    .word	0x6e10970c ; unknown opcode/data
0x01c04378:    addiu	$s0, $s0, -0x1114
0x01c0437c:    jal	0xf8c680c
0x01c04380:    lbu	$t4, 0x6c04($t8)
0x01c04384:    swc2	$12, 0x6a40($s3)
0x01c04388:    .word	0xb53d2a09 ; unknown opcode/data
0x01c0438c:    addiu	$a2, $zero, -0x5a80
0x01c04390:    .word	0x9e40b63c ; unknown opcode/data
0x01c04394:    swc2	$0, 0x2264($s2)
0x01c04398:    beq	$v1, $at, 0x1c1f3a4
0x01c0439c:    addiu	$t1, $t8, -0x68f6
0x01c043a0:    lhu	$t2, 0x6a00($s0)
0x01c043a4:    .word	0x6c00f004 ; unknown opcode/data
0x01c043a8:    .word	0x67e2b533 ; unknown opcode/data
0x01c043ac:    tnei	$s3, 0x1a03
0x01c043b0:    lbu	$t3, -0x2dfc($t8)
0x01c043b4:    lhu	$t5, 0x230d($zero)
0x01c043b8:    .word	0xed8c6d80 ; unknown opcode/data
0x01c043bc:    addiu	$a2, $t0, -0x4cd1
0x01c043c0:    ll	$zero, 0x6e00($fp)
0x01c043c4:    bne	$zero, $v1, 0x1c0abd4
0x01c043c8:    beq	$zero, $v0, 0x1c1f3d0
0x01c043cc:    ll	$zero, 0x6f01($ra)
0x01c043d0:    sb	$zero, -0x4cd3($k0)
0x01c043d4:    .word	0x6d042228 ; unknown opcode/data
0x01c043d8:    addiu	$a1, $t1, -0x12d4
0x01c043dc:    .word	0x6a40940c ; unknown opcode/data
0x01c043e0:    .word	0xb328ea8c ; unknown opcode/data
0x01c043e4:    slti	$t9, $s0, -0x4bda
0x01c043e8:    lwr	$zero, -0x3bc0($k0)
0x01c043ec:    swc2	$0, 0x2202($s2)
0x01c043f0:    .word	0xb7266c00 ; unknown opcode/data
0x01c043f4:    .word	0x6a0067bd ; unknown opcode/data
0x01c043f8:    .word	0x9f806b01 ; unknown opcode/data
0x01c043fc:    lwc1	$f30, -0x3aa3($t3)
0x01c04400:    .word	0xf020c57f ; unknown opcode/data
0x01c04404:    .word	0xf000c540 ; unknown opcode/data
0x01c04408:    .word	0x1a03051d ; unknown opcode/data
0x01c0440c:    ldc1	$f15, 0x691($t8)
0x01c04410:    .word	0x1a03960f ; unknown opcode/data
0x01c04414:    .word	0x9e800690 ; unknown opcode/data
0x01c04418:    lwr	$zero, 0x1006($k0)
0x01c0441c:    lwc1	$f0, 0x6e01($a2)
0x01c04420:    swc2	$0, 0x2202($s2)
0x01c04424:    addi	$a0, $zero, 0x6c01
0x01c04428:    .word	0x6c02970a ; unknown opcode/data
0x01c0442c:    addiu	$v0, $zero, -0x1314
0x01c04430:    addi	$a2, $s0, -0x6df5
0x01c04434:    sb	$zero, -0x4cef($sp)
0x01c04438:    .word	0x1a032503 ; unknown opcode/data
0x01c0443c:    .word	0x6c101025 ; unknown opcode/data
0x01c04440:    lhu	$t2, 0x2004($s0)
0x01c04444:    swc2	$12, 0x6804($a2)
0x01c04448:    .word	0x6c042003 ; unknown opcode/data
0x01c0444c:    addiu	$t4, $zero, -0x13d4
0x01c04450:    sh	$zero, -0x48f5($t9)
0x01c04454:    .word	0x1a032109 ; unknown opcode/data
0x01c04458:    .word	0x6c010fd4 ; unknown opcode/data
0x01c0445c:    lhu	$t2, 0x1005($t0)
0x01c04460:    .word	0xed4d6a04 ; unknown opcode/data
0x01c04464:    bne	$gp, $gp, 0x1bf9890
0x01c04468:    lbu	$s2, -0x68ed($t0)
0x01c0446c:    .word	0xef009011 ; unknown opcode/data
0x01c04470:    .word	0x6500630a ; unknown opcode/data
0x01c04474:    lb	$zero, 0x42fd($t6)
0x01c04478:    lb	$zero, 0x599b($t6)
0x01c0447c:    lb	$zero, 0x5c5d($t6)
0x01c04480:    lb	$zero, 0x5c58($t6)
0x01c04484:    lb	$zero, 0x5c5c($t6)
0x01c04488:    lb	$zero, 0x599c($t6)
0x01c0448c:    .word	0xd00b63f9 ; unknown opcode/data
0x01c04490:    .word	0xd10c620d ; unknown opcode/data
0x01c04494:    sltiu	$a0, $zero, 0x6704
0x01c04498:    .word	0x1a03b4ae ; unknown opcode/data
0x01c0449c:    .word	0x65000683 ; unknown opcode/data
0x01c044a0:    .word	0xb2ad6f00 ; unknown opcode/data
0x01c044a4:    .word	0x6c02b1ad ; unknown opcode/data
0x01c044a8:    .word	0x1a03d900 ; unknown opcode/data
0x01c044ac:    ll	$zero, 0x2b8($s7)
0x01c044b0:    .word	0xb3ab5a04 ; unknown opcode/data
0x01c044b4:    .word	0x6e0c6c0a ; unknown opcode/data
0x01c044b8:    ll	$zero, 0x6d0b($gp)
0x01c044bc:    ll	$at, -0x3c3e($sp)
0x01c044c0:    .word	0xb3a86c08 ; unknown opcode/data
0x01c044c4:    .word	0x6c046101 ; unknown opcode/data
0x01c044c8:    .word	0xb3a4c380 ; unknown opcode/data
0x01c044cc:    .word	0xb5a69b60 ; unknown opcode/data
0x01c044d0:    lwr	$zero, -0xf00($gp)
0x01c044d4:    swc2	$15, -0x5240($a0)
0x01c044d8:    pref	0, -0x1734($t0)
0x01c044dc:    lwr	$a0, -0xf00($ra)
0x01c044e0:    sh	$zero, -0x52df($t0)
0x01c044e4:    .word	0xec2cecef ; unknown opcode/data
0x01c044e8:    .word	0x6801360a ; unknown opcode/data
0x01c044ec:    .word	0xee0ccd81 ; unknown opcode/data
0x01c044f0:    andi	$a0, $t6, 0xb49e
0x01c044f4:    sh	$zero, 0x6f03($a2)
0x01c044f8:    .word	0xeeecefeb ; unknown opcode/data
0x01c044fc:    lwc1	$f0, -0x11d3($a2)
0x01c04500:    .word	0x5a04a522 ; unknown opcode/data
0x01c04504:    .word	0xee0c362a ; unknown opcode/data
0x01c04508:    ori	$a0, $t6, 0xa402
0x01c0450c:    swc2	$13, -0x1714($a1)
0x01c04510:    .word	0x6004c402 ; unknown opcode/data
0x01c04514:    .word	0x6a10a4a3 ; unknown opcode/data
0x01c04518:    lwc1	$f3, -0x1553($v0)
0x01c0451c:    sb	$t0, -0xf00($t9)
0x01c04520:    addi	$a3, $t0, -0x4d6e
0x01c04524:    .word	0x6c7fa200 ; unknown opcode/data
0x01c04528:    swc2	$12, -0x5d1e($a0)
0x01c0452c:    .word	0xececc200 ; unknown opcode/data
0x01c04530:    sb	$zero, 0x1007($s5)
0x01c04534:    .word	0xec8b6c80 ; unknown opcode/data
0x01c04538:    .word	0xed8da2c2 ; unknown opcode/data
0x01c0453c:    .word	0xeccdc2a0 ; unknown opcode/data
0x01c04540:    .word	0xf100c282 ; unknown opcode/data
0x01c04544:    .word	0xb289a329 ; unknown opcode/data
0x01c04548:    sb	$at, 0x2108($s0)
0x01c0454c:    .word	0xeccb6e02 ; unknown opcode/data
0x01c04550:    swc2	$12, -0x5d1d($a0)
0x01c04554:    .word	0xececc201 ; unknown opcode/data
0x01c04558:    sb	$at, 0x1006($s1)
0x01c0455c:    sb	$v1, 0x6c01($s5)
0x01c04560:    ll	$at, -0x1673($s1)
0x01c04564:    ll	$v1, -0x1353($s4)
0x01c04568:    sb	$t2, -0xf00($gp)
0x01c0456c:    addiu	$t0, $zero, -0x4d81
0x01c04570:    .word	0x6e03a201 ; unknown opcode/data
0x01c04574:    sb	$v1, -0x1335($s7)
0x01c04578:    ll	$at, -0x1774($s0)
0x01c0457c:    beq	$zero, $a2, 0x1bff930
0x01c04580:    .word	0x6c02a221 ; unknown opcode/data
0x01c04584:    swc2	$13, -0x5d5d($t4)
0x01c04588:    .word	0xecadc221 ; unknown opcode/data
0x01c0458c:    .word	0xf100c283 ; unknown opcode/data
0x01c04590:    .word	0xb276a38b ; unknown opcode/data
0x01c04594:    sb	$at, 0x2408($s0)
0x01c04598:    .word	0xeccb6e05 ; unknown opcode/data
0x01c0459c:    swc2	$12, -0x5d1d($a0)
0x01c045a0:    .word	0xececc201 ; unknown opcode/data
0x01c045a4:    sb	$at, 0x1006($s1)
0x01c045a8:    sb	$v1, 0x6c04($s5)
0x01c045ac:    ll	$at, -0x1673($s1)
0x01c045b0:    ll	$v1, -0x1353($s4)
0x01c045b4:    sb	$t4, -0xf00($k1)
0x01c045b8:    addi	$t3, $t8, -0x4d94
0x01c045bc:    .word	0x6809a2e1 ; unknown opcode/data
0x01c045c0:    sb	$v1, -0x14f5($s4)
0x01c045c4:    ll	$at, -0x1094($s7)
0x01c045c8:    ll	$v1, -0x1474($s3)
0x01c045cc:    .word	0xb269b468 ; unknown opcode/data
0x01c045d0:    sb	$at, 0x1007($s5)
0x01c045d4:    sb	$v1, 0x6b08($s6)
0x01c045d8:    ll	$at, -0x1293($s5)
0x01c045dc:    bne	$ra, $s5, 0x1bff514
0x01c045e0:    ldc2	$0, 0x6900($s1)
0x01c045e4:    .word	0x4a04da2d ; unknown opcode/data
0x01c045e8:    .word	0x61faea8a ; unknown opcode/data
0x01c045ec:    .word	0xb363b262 ; unknown opcode/data
0x01c045f0:    ll	$zero, 0x6c00($s4)
0x01c045f4:    swc2	$10, 0x4a01($s3)
0x01c045f8:    .word	0x1a0361fb ; unknown opcode/data
0x01c045fc:    .word	0x6c000d0d ; unknown opcode/data
0x01c04600:    .word	0xb4542a04 ; unknown opcode/data
0x01c04604:    bgezl	$s4, 0x1c0ae14
0x01c04608:    .word	0x6c306500 ; unknown opcode/data
0x01c0460c:    .word	0x03cd1a03 ; unknown opcode/data
0x01c04610:    .word	0xf0106d01 ; unknown opcode/data
0x01c04614:    .word	0x1a036d01 ; unknown opcode/data
0x01c04618:    .word	0x6c3003cd ; unknown opcode/data
0x01c0461c:    .word	0x6800b158 ; unknown opcode/data
0x01c04620:    .word	0x9e60b64e ; unknown opcode/data
0x01c04624:    ori	$t4, $t8, 0x6d00
0x01c04628:    sc	$t1, -0x2660($ra)
0x01c0462c:    sb	$a2, 0x7006($s5)
0x01c04630:    .word	0x6d016101 ; unknown opcode/data
0x01c04634:    jal	0xd2c680c
0x01c04638:    .word	0xb3486790 ; unknown opcode/data
0x01c0463c:    andi	$t4, $s0, 0x9be0
0x01c04640:    swl	$at, -0x18b7($s4)
0x01c04644:    .word	0x61037402 ; unknown opcode/data
0x01c04648:    tltiu	$s4, 0x1a03
0x01c0464c:    .word	0x48019a80 ; unknown opcode/data
0x01c04650:    bc2f	$cc1, 0x1c2068c
0x01c04654:    .word	0x680061e5 ; unknown opcode/data
0x01c04658:    .word	0xb2406e0c ; unknown opcode/data
0x01c0465c:    lwr	$zero, -0x1728($s3)
0x01c04660:    .word	0x6790e912 ; unknown opcode/data
0x01c04664:    .word	0x9fbee33d ; unknown opcode/data
0x01c04668:    jal	0x970680c
0x01c0466c:    lhu	$t0, -0x2df8($zero)
0x01c04670:    swc1	$f5, -0x6360($t1)
0x01c04674:    jalx	0x8126770
0x01c04678:    .word	0xf0606107 ; unknown opcode/data
0x01c0467c:    jalx	0x40aa6d8
0x01c04680:    .word	0x1a036103 ; unknown opcode/data
0x01c04684:    lwr	$sp, 0x68b($t4)
0x01c04688:    .word	0x700a4801 ; unknown opcode/data
0x01c0468c:    .word	0xb13661e5 ; unknown opcode/data
0x01c04690:    .word	0x1a03a9a0 ; unknown opcode/data
0x01c04694:    .word	0x6c0303cd ; unknown opcode/data
0x01c04698:    .word	0xb034a9a1 ; unknown opcode/data
0x01c0469c:    .word	0x03cd1a03 ; unknown opcode/data
0x01c046a0:    swl	$zero, 0x6c08($a1)
0x01c046a4:    .word	0x03cd1a03 ; unknown opcode/data
0x01c046a8:    swl	$at, 0x6c04($a1)
0x01c046ac:    .word	0x03cd1a03 ; unknown opcode/data
0x01c046b0:    .word	0x6c196c09 ; unknown opcode/data
0x01c046b4:    .word	0x03cd1a03 ; unknown opcode/data
0x01c046b8:    .word	0xb3326daa ; unknown opcode/data
0x01c046bc:    .word	0x1a03aba0 ; unknown opcode/data
0x01c046c0:    .word	0x6c3603cd ; unknown opcode/data
0x01c046c4:    sw	$zero, -0x48d0($sp)
0x01c046c8:    .word	0x03cd1a03 ; unknown opcode/data
0x01c046cc:    .word	0x1a036c07 ; unknown opcode/data
0x01c046d0:    .word	0x6cff0d27 ; unknown opcode/data
0x01c046d4:    .word	0x1a03b121 ; unknown opcode/data
0x01c046d8:    .word	0x6c010dde ; unknown opcode/data
0x01c046dc:    .word	0xf1009940 ; unknown opcode/data
0x01c046e0:    .word	0x1a039a90 ; unknown opcode/data
0x01c046e4:    .word	0x6d070672 ; unknown opcode/data
0x01c046e8:    beq	$v1, $s5, 0x1c0aef8
0x01c046ec:    .word	0x1a036500 ; unknown opcode/data
0x01c046f0:    .word	0x6c00108d ; unknown opcode/data
0x01c046f4:    .word	0xb4186b01 ; unknown opcode/data
0x01c046f8:    lwc1	$f0, -0x66c0($v1)
0x01c046fc:    .word	0x7001aa11 ; unknown opcode/data
0x01c04700:    .word	0xb6226002 ; unknown opcode/data
0x01c04704:    .word	0xf120c660 ; unknown opcode/data
0x01c04708:    .word	0xb5219a14 ; unknown opcode/data
0x01c0470c:    addiu	$t0, $t0, -0x12f2
0x01c04710:    sc	$s1, -0x4de0($v0)
0x01c04714:    .word	0x61045c07 ; unknown opcode/data
0x01c04718:    .word	0x1a03b40e ; unknown opcode/data
0x01c0471c:    .word	0x65000683 ; unknown opcode/data
0x01c04720:    .word	0xb31db71b ; unknown opcode/data
0x01c04724:    ldc2	$0, -0x10f2($t8)
0x01c04728:    .word	0x6d01270e ; unknown opcode/data
0x01c0472c:    .word	0x690067dd ; unknown opcode/data
0x01c04730:    ldc1	$f7, -0x4be6($zero)
0x01c04734:    lwc1	$f22, -0x394b($s5)
0x01c04738:    lwc1	$f24, -0x3949($s1)
0x01c0473c:    .word	0x05046790 ; unknown opcode/data
0x01c04740:    tnei	$s4, 0x1a03
0x01c04744:    lhu	$t5, -0x2efc($t8)
0x01c04748:    lbu	$t3, -0x6ef4($zero)
0x01c0474c:    .word	0x6307ef00 ; unknown opcode/data
0x01c04750:    lb	$zero, 0x58f0($t6)
0x01c04754:    lb	$zero, 0x5c5e($t6)
0x01c04758:    lb	$zero, 0x5ac0($t6)
0x01c0475c:    lb	$zero, 0x5c70($t6)
0x01c04760:    lb	$zero, 0x5c74($t6)
0x01c04764:    lb	$zero, 0x59c0($t6)
0x01c04768:    lb	$zero, 0x59bc($t6)
0x01c0476c:    lb	$zero, 0x5cb4($t6)
0x01c04770:    lb	$zero, 0x5c80($t6)
0x01c04774:    lb	$zero, 0x5ce8($t6)
0x01c04778:    lb	$zero, 0x5cef($t6)
0x01c0477c:    lb	$zero, 0x5d3c($t6)
0x01c04780:    lb	$zero, 0x59a8($t6)
0x01c04784:    lb	$zero, 0x59b4($t6)
0x01c04788:    lb	$zero, 0x5c6d($t6)
0x01c0478c:    sll	$zero, $at, 0
0x01c04790:    .word	0xfffdffff ; unknown opcode/data
0x01c04794:    lb	$zero, 0x599c($t6)
0x01c04798:    lb	$zero, 0x33d1($t6)
0x01c0479c:    .word	0xf020b203 ; unknown opcode/data
0x01c047a0:    swc2	$0, -0x3d80($at)
0x01c047a4:    .word	0x65006500 ; unknown opcode/data
0x01c047a8:    lb	$zero, 0x59c8($t6)
0x01c047ac:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c047b0:    .word	0xb40dea8c ; unknown opcode/data
0x01c047b4:    .word	0x6b649cc0 ; unknown opcode/data
0x01c047b8:    sw	$v0, -0xee0($s5)
0x01c047bc:    .word	0xef78e2bf ; unknown opcode/data
0x01c047c0:    sw	$s4, -0xf00($s2)
0x01c047c4:    sc	$s3, -0x14ee($s5)
0x01c047c8:    swc2	$26, 0x6a00($gp)
0x01c047cc:    swc2	$5, 0x2c01($a3)
0x01c047d0:    beql	$t8, $at, 0x1bff41c
0x01c047d4:    beql	$k1, $a0, 0x1c1cbec
0x01c047d8:    .word	0x60026a64 ; unknown opcode/data
0x01c047dc:    swc2	$12, 0x6aff($s3)
0x01c047e0:    .word	0x6500e820 ; unknown opcode/data
0x01c047e4:    lb	$zero, 0x5ac0($t6)
0x01c047e8:    .word	0x63fd6aff ; unknown opcode/data
0x01c047ec:    .word	0x6205ea8c ; unknown opcode/data
0x01c047f0:    addi	$t1, $s0, -0x4cf3
0x01c047f4:    .word	0xf008aba0 ; unknown opcode/data
0x01c047f8:    swc2	$11, 0x6e01($s6)
0x01c047fc:    .word	0x6c00f010 ; unknown opcode/data
0x01c04800:    .word	0xec8beaac ; unknown opcode/data
0x01c04804:    .word	0xf0081004 ; unknown opcode/data
0x01c04808:    swl	$zero, 0x6f00($gp)
0x01c0480c:    swc2	$13, -0x1515($s4)
0x01c04810:    .word	0xb305cb40 ; unknown opcode/data
0x01c04814:    .word	0x1a03aba0 ; unknown opcode/data
0x01c04818:    .word	0x6c150da1 ; unknown opcode/data
0x01c0481c:    .word	0xef009705 ; unknown opcode/data
0x01c04820:    .word	0x65006303 ; unknown opcode/data
0x01c04824:    lb	$zero, 0x59ec($t6)
0x01c04828:    .word	0x6aff63fd ; unknown opcode/data
0x01c0482c:    .word	0xd0046205 ; unknown opcode/data
0x01c04830:    .word	0xb519eaac ; unknown opcode/data
0x01c04834:    lwr	$zero, -0x62a0($t8)
0x01c04838:    sc	$s1, -0x4ce8($gp)
0x01c0483c:    addi	$t0, $s0, -0x3bc0
0x01c04840:    sb	$zero, -0x4be9($fp)
0x01c04844:    .word	0x6a002e02 ; unknown opcode/data
0x01c04848:    .word	0x4b011003 ; unknown opcode/data
0x01c0484c:    .word	0x61f9eb8a ; unknown opcode/data
0x01c04850:    sb	$zero, -0x4cec($ra)
0x01c04854:    addiu	$s6, $t8, -0x10b2
0x01c04858:    .word	0xb313c340 ; unknown opcode/data
0x01c0485c:    .word	0xf0012205 ; unknown opcode/data
0x01c04860:    swl	$zero, 0x6a01($gp)
0x01c04864:    beq	$zero, $a3, 0x1bff194
0x01c04868:    .word	0xf001aba0 ; unknown opcode/data
0x01c0486c:    sdc1	$f0, 0x6a00($zero)
0x01c04870:    swc2	$13, 0x6c01($s5)
0x01c04874:    swc2	$12, -0x1375($s4)
0x01c04878:    .word	0xb30bcb40 ; unknown opcode/data
0x01c0487c:    .word	0x1a03aba0 ; unknown opcode/data
0x01c04880:    .word	0x6c160da1 ; unknown opcode/data
0x01c04884:    .word	0x9fc0b704 ; unknown opcode/data
0x01c04888:    lhu	$a1, -0x2200($t8)
0x01c0488c:    .word	0xef009004 ; unknown opcode/data
0x01c04890:    .word	0x65006303 ; unknown opcode/data
0x01c04894:    lb	$zero, 0x5574($t6)
0x01c04898:    lb	$zero, 0x5d14($t6)
0x01c0489c:    lb	$zero, 0x5d1b($t6)
0x01c048a0:    lb	$zero, 0x59fc($t6)
0x01c048a4:    lb	$zero, 0x59f0($t6)
0x01c048a8:    .word	0xd10863fb ; unknown opcode/data
0x01c048ac:    .word	0xd0076209 ; unknown opcode/data
0x01c048b0:    lwr	$zero, -0x4eee($t2)
0x01c048b4:    .word	0xb0129ac0 ; unknown opcode/data
0x01c048b8:    .word	0xf180a880 ; unknown opcode/data
0x01c048bc:    .word	0xedab6d01 ; unknown opcode/data
0x01c048c0:    .word	0x4b016bff ; unknown opcode/data
0x01c048c4:    .word	0xed6ded8c ; unknown opcode/data
0x01c048c8:    .word	0x6f1ff7ff ; unknown opcode/data
0x01c048cc:    .word	0x6c16edec ; unknown opcode/data
0x01c048d0:    .word	0x1a03c8a0 ; unknown opcode/data
0x01c048d4:    ldc1	$f4, 0x3cd($s0)
0x01c048d8:    sdc1	$f31, -0x5760($s3)
0x01c048dc:    .word	0xed8c6c1f ; unknown opcode/data
0x01c048e0:    .word	0x1a036c16 ; unknown opcode/data
0x01c048e4:    lwc2	$0, 0x3cd($a1)
0x01c048e8:    lbu	$a0, -0x66a0($s0)
0x01c048ec:    lhu	$t1, -0x24c0($t8)
0x01c048f0:    lbu	$a3, -0x6ef8($zero)
0x01c048f4:    .word	0x6305ef00 ; unknown opcode/data
0x01c048f8:    lb	$zero, 0x5574($t6)
0x01c048fc:    lb	$zero, 0x59f0($t6)
0x01c04900:    .word	0xd10663fc ; unknown opcode/data
0x01c04904:    .word	0x6c216724 ; unknown opcode/data
0x01c04908:    .word	0x1a036207 ; unknown opcode/data
0x01c0490c:    .word	0xd0051047 ; unknown opcode/data
0x01c04910:    swc2	$12, 0x6b03($t9)
0x01c04914:    sdc1	$f25, 0x3460($ra)
0x01c04918:    ori	$s0, $gp, 0x681f
0x01c0491c:    swc2	$13, -0x17b4($a3)
0x01c04920:    .word	0x1a036c21 ; unknown opcode/data
0x01c04924:    .word	0x67b003cd ; unknown opcode/data
0x01c04928:    .word	0x6e00f008 ; unknown opcode/data
0x01c0492c:    sdc1	$f31, -0x1635($ra)
0x01c04930:    swc2	$13, 0x6d1f($t0)
0x01c04934:    .word	0x67b1e9ac ; unknown opcode/data
0x01c04938:    .word	0x03cd1a03 ; unknown opcode/data
0x01c0493c:    .word	0x1a036c21 ; unknown opcode/data
0x01c04940:    .word	0x6c2002c4 ; unknown opcode/data
0x01c04944:    .word	0x6d1ff7e7 ; unknown opcode/data
0x01c04948:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c0494c:    .word	0x6c21ed2c ; unknown opcode/data
0x01c04950:    .word	0x03cd1a03 ; unknown opcode/data
0x01c04954:    .word	0x1a03ed4c ; unknown opcode/data
0x01c04958:    .word	0x6c3f1047 ; unknown opcode/data
0x01c0495c:    .word	0x6b00f407 ; unknown opcode/data
0x01c04960:    ori	$v0, $v1, 0xeb4c
0x01c04964:    .word	0x6b00348a ; unknown opcode/data
0x01c04968:    .word	0x4cff2407 ; unknown opcode/data
0x01c0496c:    .word	0xece46f01 ; unknown opcode/data
0x01c04970:    andi	$zero, $a2, 0x36e0
0x01c04974:    andi	$v1, $sp, 0x3503
0x01c04978:    swc2	$13, -0x68f9($s3)
0x01c0497c:    .word	0x6c1ff3e0 ; unknown opcode/data
0x01c04980:    lbu	$a2, -0x1574($t0)
0x01c04984:    .word	0xef009005 ; unknown opcode/data
0x01c04988:    .word	0x65006304 ; unknown opcode/data
0x01c0498c:    .word	0x6c0263fc ; unknown opcode/data
0x01c04990:    .word	0xd1066207 ; unknown opcode/data
0x01c04994:    beqz	$s2, 0x1c0b1a4
0x01c04998:    .word	0xf3e0d005 ; unknown opcode/data
0x01c0499c:    swc2	$12, 0x681f($s0)
0x01c049a0:    andi	$zero, $t2, 0xf500
0x01c049a4:    beqz	$s2, 0x1c0b1b4
0x01c049a8:    swc2	$12, 0x6c01($s0)
0x01c049ac:    andi	$t0, $s3, 0x3340
0x01c049b0:    .word	0x1a036c00 ; unknown opcode/data
0x01c049b4:    sc	$a1, 0x1240($t2)
0x01c049b8:    swc2	$12, -0x68f9($s0)
0x01c049bc:    lbu	$a2, -0x1eb7($t0)
0x01c049c0:    .word	0xef009005 ; unknown opcode/data
0x01c049c4:    .word	0x65006304 ; unknown opcode/data
0x01c049c8:    .word	0xd00463fd ; unknown opcode/data
0x01c049cc:    .word	0x1a036205 ; unknown opcode/data
0x01c049d0:    .word	0x6c000d0d ; unknown opcode/data
0x01c049d4:    addi	$s1, $s0, 0x6800
0x01c049d8:    beq	$v0, $a3, 0x1c0b1e8
0x01c049dc:    .word	0x6b806c14 ; unknown opcode/data
0x01c049e0:    .word	0x6802eb4c ; unknown opcode/data
0x01c049e4:    .word	0x1a032b07 ; unknown opcode/data
0x01c049e8:    .word	0x6c101025 ; unknown opcode/data
0x01c049ec:    .word	0xb2066c01 ; unknown opcode/data
0x01c049f0:    .word	0x6801c280 ; unknown opcode/data
0x01c049f4:    beq	$a0, $t5, 0x1c0b204
0x01c049f8:    lhu	$a1, 0x6c00($t8)
0x01c049fc:    lbu	$a0, 0x6750($zero)
0x01c04a00:    .word	0x6303ef00 ; unknown opcode/data
0x01c04a04:    lb	$zero, 0x599b($t6)
0x01c04a08:    .word	0x63fd444f ; unknown opcode/data
0x01c04a0c:    .word	0xd0045a0a ; unknown opcode/data
0x01c04a10:    .word	0x67046205 ; unknown opcode/data
0x01c04a14:    jal	0x11807c
0x01c04a18:    swc1	$f21, 0x3644($a2)
0x01c04a1c:    swc1	$f13, -0x72c0($v0)
0x01c04a20:    .word	0x6500eb00 ; unknown opcode/data
0x01c04a24:    .word	0x00390039 ; unknown opcode/data
0x01c04a28:    dlsa	$zero, $zero, $s5, 1
0x01c04a2c:    multu	$zero, $ra
0x01c04a30:    or	$zero, $at, $t3
0x01c04a34:    .word	0x003d003d ; unknown opcode/data
0x01c04a38:    beq	$zero, $s4, 0x1c1f43c
0x01c04a3c:    .word	0x4a016aff ; unknown opcode/data
0x01c04a40:    .word	0xf1801011 ; unknown opcode/data
0x01c04a44:    beq	$zero, $t6, 0x1c1f248
0x01c04a48:    .word	0x6a00f280 ; unknown opcode/data
0x01c04a4c:    .word	0xf300100b ; unknown opcode/data
0x01c04a50:    beq	$zero, $t0, 0x1c1f254
0x01c04a54:    .word	0x1a03b410 ; unknown opcode/data
0x01c04a58:    .word	0x65000683 ; unknown opcode/data
0x01c04a5c:    beq	$zero, $v0, 0x1c1f260
0x01c04a60:    .word	0x6a00f380 ; unknown opcode/data
0x01c04a64:    swl	$zero, -0x4cf3($ra)
0x01c04a68:    .word	0x6d01f380 ; unknown opcode/data
0x01c04a6c:    .word	0xedecedab ; unknown opcode/data
0x01c04a70:    .word	0x6e00f002 ; unknown opcode/data
0x01c04a74:    .word	0xed4dedcd ; unknown opcode/data
0x01c04a78:    .word	0x6c1ff7ff ; unknown opcode/data
0x01c04a7c:    lwc2	$0, -0x1274($sp)
0x01c04a80:    .word	0x03cd1a03 ; unknown opcode/data
0x01c04a84:    .word	0xb7066c13 ; unknown opcode/data
0x01c04a88:    lhu	$a1, -0x20ff($t8)
0x01c04a8c:    .word	0xef009004 ; unknown opcode/data
0x01c04a90:    .word	0x65006303 ; unknown opcode/data
0x01c04a94:    lb	$zero, 0x58f0($t6)
0x01c04a98:    lb	$zero, 0x59f2($t6)
0x01c04a9c:    lb	$zero, 0x59c8($t6)
0x01c04aa0:    .word	0xd10663fc ; unknown opcode/data
0x01c04aa4:    .word	0xd0056207 ; unknown opcode/data
0x01c04aa8:    .word	0x1a03b263 ; unknown opcode/data
0x01c04aac:    lwr	$zero, 0x3c2($s0)
0x01c04ab0:    .word	0xb2626722 ; unknown opcode/data
0x01c04ab4:    .word	0x6b019a80 ; unknown opcode/data
0x01c04ab8:    slti	$t4, $t8, -0x1472
0x01c04abc:    .word	0x9ea0b660 ; unknown opcode/data
0x01c04ac0:    sc	$a3, -0x4ba0($t5)
0x01c04ac4:    .word	0xf0a0ec23 ; unknown opcode/data
0x01c04ac8:    .word	0xb75f600e ; unknown opcode/data
0x01c04acc:    .word	0x6b02cf60 ; unknown opcode/data
0x01c04ad0:    beq	$a1, $t1, 0x1bfb454
0x01c04ad4:    .word	0x61187403 ; unknown opcode/data
0x01c04ad8:    lwr	$zero, -0x4da4($s4)
0x01c04adc:    .word	0x60025c02 ; unknown opcode/data
0x01c04ae0:    ldc2	$0, 0x6d02($s5)
0x01c04ae4:    .word	0xb258b65a ; unknown opcode/data
0x01c04ae8:    swl	$zero, -0x5180($s5)
0x01c04aec:    .word	0x9fc0b757 ; unknown opcode/data
0x01c04af0:    swc2	$27, -0x1b53($fp)
0x01c04af4:    swc2	$5, 0x2e01($a3)
0x01c04af8:    swc2	$16, 0x6c01($s0)
0x01c04afc:    addi	$at, $s0, 0x6500
0x01c04b00:    .word	0x1a036c00 ; unknown opcode/data
0x01c04b04:    .word	0x650011fa ; unknown opcode/data
0x01c04b08:    sw	$zero, -0x48b1($k1)
0x01c04b0c:    .word	0xf0805b0a ; unknown opcode/data
0x01c04b10:    .word	0xb350610a ; unknown opcode/data
0x01c04b14:    .word	0x6a00b450 ; unknown opcode/data
0x01c04b18:    .word	0x4b02aba0 ; unknown opcode/data
0x01c04b1c:    sc	$t1, -0x1476($s5)
0x01c04b20:    .word	0x6c0a61fb ; unknown opcode/data
0x01c04b24:    sltiu	$at, $zero, -0x1565
0x01c04b28:    .word	0xb444e8e5 ; unknown opcode/data
0x01c04b2c:    .word	0x73029c60 ; unknown opcode/data
0x01c04b30:    .word	0x6500ea12 ; unknown opcode/data
0x01c04b34:    .word	0x5b036011 ; unknown opcode/data
0x01c04b38:    addi	$a0, $t8, 0x6002
0x01c04b3c:    .word	0x5b05106a ; unknown opcode/data
0x01c04b40:    beq	$v0, $v0, 0x1c1cce4
0x01c04b44:    .word	0x9d60b545 ; unknown opcode/data
0x01c04b48:    .word	0xf10042e7 ; unknown opcode/data
0x01c04b4c:    .word	0x4f2babd4 ; unknown opcode/data
0x01c04b50:    .word	0x605fefc3 ; unknown opcode/data
0x01c04b54:    .word	0xdcc06e02 ; unknown opcode/data
0x01c04b58:    .word	0xb33b6c00 ; unknown opcode/data
0x01c04b5c:    lwc2	$0, -0x48c1($gp)
0x01c04b60:    .word	0xf1009f80 ; unknown opcode/data
0x01c04b64:    swc2	$3, -0x538c($s3)
0x01c04b68:    .word	0xb0346105 ; unknown opcode/data
0x01c04b6c:    ldc2	$0, 0x6a00($v0)
0x01c04b70:    beq	$v0, $t7, 0x1c1eb90
0x01c04b74:    bc3tl	0x1c15614
0x01c04b78:    .word	0x6108ed63 ; unknown opcode/data
0x01c04b7c:    .word	0xb439b338 ; unknown opcode/data
0x01c04b80:    .word	0xb62e6f04 ; unknown opcode/data
0x01c04b84:    .word	0xdee0dc60 ; unknown opcode/data
0x01c04b88:    beq	$zero, $s1, 0x1c1fb98
0x01c04b8c:    swc2	$3, 0x4a32($s3)
0x01c04b90:    .word	0xb634b52a ; unknown opcode/data
0x01c04b94:    .word	0xb7346106 ; unknown opcode/data
0x01c04b98:    .word	0xdee06a04 ; unknown opcode/data
0x01c04b9c:    .word	0x6c05dd40 ; unknown opcode/data
0x01c04ba0:    .word	0xb3321006 ; unknown opcode/data
0x01c04ba4:    .word	0x6e04de60 ; unknown opcode/data
0x01c04ba8:    .word	0xf120ddc0 ; unknown opcode/data
0x01c04bac:    .word	0x1a039c84 ; unknown opcode/data
0x01c04bb0:    .word	0x65001282 ; unknown opcode/data
0x01c04bb4:    .word	0xb52e6c00 ; unknown opcode/data
0x01c04bb8:    .word	0x1a03c580 ; unknown opcode/data
0x01c04bbc:    .word	0x6c0011fa ; unknown opcode/data
0x01c04bc0:    .word	0x60277007 ; unknown opcode/data
0x01c04bc4:    beq	$at, $a1, 0x1c1ebd8
0x01c04bc8:    lwr	$zero, -0x4cdc($fp)
0x01c04bcc:    sw	$s4, -0xf00($s7)
0x01c04bd0:    .word	0x611ceae3 ; unknown opcode/data
0x01c04bd4:    sb	$zero, -0x4dda($s5)
0x01c04bd8:    .word	0xb7262d04 ; unknown opcode/data
0x01c04bdc:    .word	0xdf206c01 ; unknown opcode/data
0x01c04be0:    .word	0xb625c280 ; unknown opcode/data
0x01c04be4:    slti	$a3, $s0, -0x59c0
0x01c04be8:    lwr	$zero, -0x4dde($s7)
0x01c04bec:    .word	0x9ca0b41d ; unknown opcode/data
0x01c04bf0:    swc2	$3, -0x1e11($sp)
0x01c04bf4:    .word	0xb414610b ; unknown opcode/data
0x01c04bf8:    .word	0x6f006e01 ; unknown opcode/data
0x01c04bfc:    .word	0xb50fb310 ; unknown opcode/data
0x01c04c00:    ldc2	$0, -0x3320($t9)
0x01c04c04:    .word	0x1a03ddc0 ; unknown opcode/data
0x01c04c08:    .word	0x678611fa ; unknown opcode/data
0x01c04c0c:    .word	0xb21a6e00 ; unknown opcode/data
0x01c04c10:    .word	0xb412c2c0 ; unknown opcode/data
0x01c04c14:    .word	0x9c60b208 ; unknown opcode/data
0x01c04c18:    .word	0xf1009ae6 ; unknown opcode/data
0x01c04c1c:    sc	$a3, -0x6448($t7)
0x01c04c20:    .word	0x6001ed23 ; unknown opcode/data
0x01c04c24:    lhu	$a3, 0x6807($t8)
0x01c04c28:    lbu	$a2, 0x6750($t0)
0x01c04c2c:    .word	0xef009005 ; unknown opcode/data
0x01c04c30:    .word	0x65006304 ; unknown opcode/data
0x01c04c34:    lb	$zero, 0x59c8($t6)
0x01c04c38:    lb	$zero, 0x5cf4($t6)
0x01c04c3c:    lb	$zero, 0x5d08($t6)
0x01c04c40:    .word	0x000effff ; unknown opcode/data
0x01c04c44:    lb	$zero, 0x5cfc($t6)
0x01c04c48:    lb	$zero, 0x59f8($t6)
0x01c04c4c:    lb	$zero, 0x5cfa($t6)
0x01c04c50:    lb	$zero, 0x5d28($t6)
0x01c04c54:    lb	$zero, 0x5d3c($t6)
0x01c04c58:    lb	$zero, 0x5ac0($t6)
0x01c04c5c:    .word	0x002d0000 ; unknown opcode/data
0x01c04c60:    lb	$zero, 0x5d0c($t6)
0x01c04c64:    .word	0x005a0000 ; unknown opcode/data
0x01c04c68:    .word	0x00870000 ; unknown opcode/data
0x01c04c6c:    lb	$zero, 0x5cff($t6)
0x01c04c70:    lb	$zero, 0x5d10($t6)
0x01c04c74:    lb	$zero, 0x5cfe($t6)
0x01c04c78:    .word	0xd00463fd ; unknown opcode/data
0x01c04c7c:    .word	0xb0156205 ; unknown opcode/data
0x01c04c80:    .word	0xf1009840 ; unknown opcode/data
0x01c04c84:    .word	0x1a039a90 ; unknown opcode/data
0x01c04c88:    .word	0x65000674 ; unknown opcode/data
0x01c04c8c:    sdbbp	0x87fdf
0x01c04c90:    sdc1	$f31, 0x6103($ra)
0x01c04c94:    beq	$zero, $t8, 0x1c1f514
0x01c04c98:    .word	0xf020b40f ; unknown opcode/data
0x01c04c9c:    addi	$t6, $t8, -0x5ba0
0x01c04ca0:    .word	0x9d60b50e ; unknown opcode/data
0x01c04ca4:    .word	0x600a7304 ; unknown opcode/data
0x01c04ca8:    .word	0x60087303 ; unknown opcode/data
0x01c04cac:    swc2	$24, 0x6b03($s3)
0x01c04cb0:    .word	0xf1009840 ; unknown opcode/data
0x01c04cb4:    .word	0xee12aafe ; unknown opcode/data
0x01c04cb8:    beq	$zero, $v1, 0x1bfe860
0x01c04cbc:    swc2	$24, 0x6803($s0)
0x01c04cc0:    sdc1	$f31, -0x15ee($ra)
0x01c04cc4:    swc2	$12, 0x6c1f($s4)
0x01c04cc8:    lbu	$a0, -0x68fb($zero)
0x01c04ccc:    .word	0x6303ef00 ; unknown opcode/data
0x01c04cd0:    lb	$zero, 0x5ac0($t6)
0x01c04cd4:    lb	$zero, 0x59c8($t6)
0x01c04cd8:    lb	$zero, 0x5cf4($t6)
0x01c04cdc:    .word	0xd10663fc ; unknown opcode/data
0x01c04ce0:    .word	0x6207d005 ; unknown opcode/data
0x01c04ce4:    beq	$t8, $fp, 0x1c0b4f4
0x01c04ce8:    .word	0xb3196724 ; unknown opcode/data
0x01c04cec:    lwc2	$6, 0x6702($k0)
0x01c04cf0:    .word	0x72049b40 ; unknown opcode/data
0x01c04cf4:    .word	0xb517611c ; unknown opcode/data
0x01c04cf8:    .word	0x4cfd9d80 ; unknown opcode/data
0x01c04cfc:    .word	0x60175c02 ; unknown opcode/data
0x01c04d00:    sdbbp	0x7fdf
0x01c04d04:    .word	0xb714601c ; unknown opcode/data
0x01c04d08:    .word	0x6c5f9fc0 ; unknown opcode/data
0x01c04d0c:    sw	$v0, -0xee0($s7)
0x01c04d10:    sc	$s7, 0x6a64($a3)
0x01c04d14:    sdc1	$f31, -0x1268($ra)
0x01c04d18:    swc2	$18, 0x6e1f($t8)
0x01c04d1c:    .word	0x65006500 ; unknown opcode/data
0x01c04d20:    slti	$at, $s0, -0x14a6
0x01c04d24:    swc2	$18, -0x171b($zero)
0x01c04d28:    sc	$at, -0x1734($a3)
0x01c04d2c:    sdc1	$f31, -0x1734($ra)
0x01c04d30:    .word	0x6005701f ; unknown opcode/data
0x01c04d34:    .word	0x1a032104 ; unknown opcode/data
0x01c04d38:    .word	0x679011eb ; unknown opcode/data
0x01c04d3c:    lhu	$a3, -0x3ec0($t8)
0x01c04d40:    lbu	$a2, 0x6750($t0)
0x01c04d44:    .word	0xef009005 ; unknown opcode/data
0x01c04d48:    .word	0x65006304 ; unknown opcode/data
0x01c04d4c:    lb	$zero, 0x59c8($t6)
0x01c04d50:    lb	$zero, 0x5cf4($t6)
0x01c04d54:    lb	$zero, 0x5ac0($t6)
0x01c04d58:    .word	0x63fdb30c ; unknown opcode/data
0x01c04d5c:    .word	0x62059b40 ; unknown opcode/data
0x01c04d60:    lwr	$t0, -0xee0($s4)
0x01c04d64:    .word	0x06741a03 ; unknown opcode/data
0x01c04d68:    sdc1	$f31, 0x6500($ra)
0x01c04d6c:    .word	0x6103721f ; unknown opcode/data
0x01c04d70:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c04d74:    .word	0x6d061006 ; unknown opcode/data
0x01c04d78:    sdc1	$f31, -0x1548($ra)
0x01c04d7c:    swc2	$18, 0x6c1f($s0)
0x01c04d80:    lhu	$a1, -0x1574($t8)
0x01c04d84:    .word	0x6303ef00 ; unknown opcode/data
0x01c04d88:    lb	$zero, 0x5ac0($t6)
0x01c04d8c:    .word	0x620b63fa ; unknown opcode/data
0x01c04d90:    .word	0xd009d10a ; unknown opcode/data
0x01c04d94:    lwr	$zero, -0x4c71($t8)
0x01c04d98:    addiu	$s5, $zero, -0xf00
0x01c04d9c:    swc2	$14, 0x6901($t4)
0x01c04da0:    .word	0x1a032937 ; unknown opcode/data
0x01c04da4:    .word	0xd30603c2 ; unknown opcode/data
0x01c04da8:    sdc1	$f31, -0x69fa($ra)
0x01c04dac:    .word	0xb58a6b1f ; unknown opcode/data
0x01c04db0:    .word	0xdd60de46 ; unknown opcode/data
0x01c04db4:    .word	0xb78ab289 ; unknown opcode/data
0x01c04db8:    .word	0x6b00b48a ; unknown opcode/data
0x01c04dbc:    lwc2	$0, -0x3ba0($s1)
0x01c04dc0:    .word	0x6a04cf20 ; unknown opcode/data
0x01c04dc4:    .word	0xb389b788 ; unknown opcode/data
0x01c04dc8:    .word	0x6e01b589 ; unknown opcode/data
0x01c04dcc:    sb	$zero, -0x20c0($k0)
0x01c04dd0:    .word	0xb488c5c0 ; unknown opcode/data
0x01c04dd4:    pref	0, -0x4a78($t1)
0x01c04dd8:    addi	$a3, $s0, -0x23e0
0x01c04ddc:    .word	0x9f20b787 ; unknown opcode/data
0x01c04de0:    lwr	$t0, -0xee0($t4)
0x01c04de4:    bltzall	$s3, 0x1c0b5f4
0x01c04de8:    .word	0x1a036d07 ; unknown opcode/data
0x01c04dec:    .word	0x6c011282 ; unknown opcode/data
0x01c04df0:    .word	0x1a036d01 ; unknown opcode/data
0x01c04df4:    .word	0x6c000cd5 ; unknown opcode/data
0x01c04df8:    beq	$t7, $k0, 0x1c0b608
0x01c04dfc:    .word	0xb4806c00 ; unknown opcode/data
0x01c04e00:    .word	0x066f1a03 ; unknown opcode/data
0x01c04e04:    .word	0x6a006d00 ; unknown opcode/data
0x01c04e08:    .word	0xf004d204 ; unknown opcode/data
0x01c04e0c:    beq	$a2, $a0, 0x1c1fe10
0x01c04e10:    .word	0xf0c07402 ; unknown opcode/data
0x01c04e14:    .word	0x1a036106 ; unknown opcode/data
0x01c04e18:    .word	0x6500131e ; unknown opcode/data
0x01c04e1c:    sdbbp	0x87fdf
0x01c04e20:    .word	0xb46e6105 ; unknown opcode/data
0x01c04e24:    .word	0x4a01ac40 ; unknown opcode/data
0x01c04e28:    beq	$zero, $s2, 0x1bf7f2c
0x01c04e2c:    swl	$zero, -0x4c94($t9)
0x01c04e30:    swc2	$27, 0x6c0a($t4)
0x01c04e34:    swc2	$5, 0x2c01($a3)
0x01c04e38:    .word	0xee10b772 ; unknown opcode/data
0x01c04e3c:    swc1	$f25, 0x35c4($sp)
0x01c04e40:    sdc1	$f31, -0x31c0($ra)
0x01c04e44:    .word	0x41c16d1f ; unknown opcode/data
0x01c04e48:    lwc2	$0, -0x1154($fp)
0x01c04e4c:    lwc2	$0, 0x2e01($gp)
0x01c04e50:    lwr	$zero, -0x4e9f($t2)
0x01c04e54:    sdbbp	0x87fdf
0x01c04e58:    .word	0xb35e6103 ; unknown opcode/data
0x01c04e5c:    beq	$zero, $t5, 0x1befb78
0x01c04e60:    .word	0x5a08f541 ; unknown opcode/data
0x01c04e64:    .word	0xb25b600b ; unknown opcode/data
0x01c04e68:    sdc1	$f1, -0x557a($s6)
0x01c04e6c:    .word	0x61065c19 ; unknown opcode/data
0x01c04e70:    beq	$s1, $t2, 0x1c0b680
0x01c04e74:    sdc1	$f1, 0x6500($s6)
0x01c04e78:    ldc2	$0, 0x6a18($t2)
0x01c04e7c:    beq	$s3, $s2, 0x1c0b68c
0x01c04e80:    .word	0x67226500 ; unknown opcode/data
0x01c04e84:    swc2	$14, 0x6a01($s1)
0x01c04e88:    .word	0xb1582a1c ; unknown opcode/data
0x01c04e8c:    .word	0xb556a100 ; unknown opcode/data
0x01c04e90:    addi	$a3, $zero, -0x22c0
0x01c04e94:    .word	0x9ee0b659 ; unknown opcode/data
0x01c04e98:    .word	0x9f88f120 ; unknown opcode/data
0x01c04e9c:    bgezall	$s3, 0x1c0b6ac
0x01c04ea0:    .word	0x1a036500 ; unknown opcode/data
0x01c04ea4:    .word	0x6c011282 ; unknown opcode/data
0x01c04ea8:    beq	$t7, $k0, 0x1c0b6b8
0x01c04eac:    .word	0x6c006c00 ; unknown opcode/data
0x01c04eb0:    jal	0x354680c
0x01c04eb4:    .word	0xb45267a4 ; unknown opcode/data
0x01c04eb8:    .word	0x066f1a03 ; unknown opcode/data
0x01c04ebc:    .word	0x68016d00 ; unknown opcode/data
0x01c04ec0:    addi	$v0, $t3, 0x1070
0x01c04ec4:    .word	0x60025802 ; unknown opcode/data
0x01c04ec8:    beq	$v0, $fp, 0x1c1eed4
0x01c04ecc:    sh	$zero, -0x4bb9($v1)
0x01c04ed0:    .word	0x1a032348 ; unknown opcode/data
0x01c04ed4:    .word	0x65001356 ; unknown opcode/data
0x01c04ed8:    sdbbp	0x87fdf
0x01c04edc:    .word	0xb3466055 ; unknown opcode/data
0x01c04ee0:    .word	0x6c05aba0 ; unknown opcode/data
0x01c04ee4:    sltiu	$at, $zero, -0x1265
0x01c04ee8:    .word	0xb747e8e5 ; unknown opcode/data
0x01c04eec:    ori	$a0, $s6, 0xee10
0x01c04ef0:    pref	0, -0x1827($s2)
0x01c04ef4:    sdc1	$f31, 0x4541($ra)
0x01c04ef8:    swc2	$12, 0x6d1f($s5)
0x01c04efc:    slti	$at, $s0, -0x34c0
0x01c04f00:    .word	0xb43dcb80 ; unknown opcode/data
0x01c04f04:    .word	0x5b05ac60 ; unknown opcode/data
0x01c04f08:    .word	0xb73f613f ; unknown opcode/data
0x01c04f0c:    sw	$at, -0x5040($k0)
0x01c04f10:    swc1	$f13, -0x505e($s2)
0x01c04f14:    sc	$t9, -0x507d($sp)
0x01c04f18:    swc1	$f21, -0x50bc($s4)
0x01c04f1c:    .word	0x6c05e54d ; unknown opcode/data
0x01c04f20:    sltiu	$at, $zero, -0x1465
0x01c04f24:    .word	0xb635e8e5 ; unknown opcode/data
0x01c04f28:    .word	0xf1209ee0 ; unknown opcode/data
0x01c04f2c:    swc2	$18, -0x5054($s0)
0x01c04f30:    swc2	$3, 0x4ae2($s5)
0x01c04f34:    .word	0x613fb22f ; unknown opcode/data
0x01c04f38:    .word	0x6f011042 ; unknown opcode/data
0x01c04f3c:    beq	$zero, $s1, 0x1bfbac0
0x01c04f40:    .word	0x6b006e02 ; unknown opcode/data
0x01c04f44:    ldc2	$0, -0x4ada($s6)
0x01c04f48:    .word	0x03c21a03 ; unknown opcode/data
0x01c04f4c:    .word	0x6801cd60 ; unknown opcode/data
0x01c04f50:    .word	0xb125b42e ; unknown opcode/data
0x01c04f54:    ldc2	$0, -0x23c0($t0)
0x01c04f58:    beq	$t7, $k0, 0x1c0b768
0x01c04f5c:    .word	0x680b6790 ; unknown opcode/data
0x01c04f60:    .word	0x6a021013 ; unknown opcode/data
0x01c04f64:    slti	$t1, $zero, -0x17b2
0x01c04f68:    .word	0x9ca0b424 ; unknown opcode/data
0x01c04f6c:    .word	0x9d84f120 ; unknown opcode/data
0x01c04f70:    beq	$s4, $v0, 0x1c0b780
0x01c04f74:    .word	0xb71a6500 ; unknown opcode/data
0x01c04f78:    .word	0x1a03cf00 ; unknown opcode/data
0x01c04f7c:    .word	0x679112a8 ; unknown opcode/data
0x01c04f80:    .word	0x67027202 ; unknown opcode/data
0x01c04f84:    .word	0x68046101 ; unknown opcode/data
0x01c04f88:    .word	0x1a03b41d ; unknown opcode/data
0x01c04f8c:    .word	0x6d00066f ; unknown opcode/data
0x01c04f90:    .word	0xd2046a00 ; unknown opcode/data
0x01c04f94:    .word	0x6c00f010 ; unknown opcode/data
0x01c04f98:    .word	0x6e02b519 ; unknown opcode/data
0x01c04f9c:    tnei	$s3, 0x1a03
0x01c04fa0:    .word	0xb20c67e2 ; unknown opcode/data
0x01c04fa4:    swc2	$14, -0x65e0($t0)
0x01c04fa8:    ldc2	$0, 0x210e($s0)
0x01c04fac:    addi	$t3, $s0, -0x65be
0x01c04fb0:    .word	0x6790ea40 ; unknown opcode/data
0x01c04fb4:    lwr	$zero, 0x1008($s3)
0x01c04fb8:    .word	0x61bf7301 ; unknown opcode/data
0x01c04fbc:    lwr	$zero, 0x17d2($s6)
0x01c04fc0:    .word	0x61be7602 ; unknown opcode/data
0x01c04fc4:    lhu	$t3, 0x17e1($t8)
0x01c04fc8:    lbu	$t1, -0x6ef6($zero)
0x01c04fcc:    .word	0x6306ef00 ; unknown opcode/data
0x01c04fd0:    lb	$zero, 0x59c8($t6)
0x01c04fd4:    lb	$zero, 0x59f4($t6)
0x01c04fd8:    lb	$zero, 0x5cfa($t6)
0x01c04fdc:    lb	$zero, 0x5cfc($t6)
0x01c04fe0:    lb	$zero, 0x5cff($t6)
0x01c04fe4:    lb	$zero, 0x5cf4($t6)
0x01c04fe8:    lb	$zero, 0x5cf0($t6)
0x01c04fec:    lb	$zero, 0x5cfe($t6)
0x01c04ff0:    lb	$zero, 0x5d04($t6)
0x01c04ff4:    lb	$zero, 0x5d00($t6)
0x01c04ff8:    lb	$zero, 0x5ac0($t6)
0x01c04ffc:    lb	$zero, 0x4d8d($t6)
0x01c05000:    lb	$zero, 0x5d28($t6)
0x01c05004:    lb	$zero, 0x5d1c($t6)
0x01c05008:    lb	$zero, 0x5d08($t6)
0x01c0500c:    .word	0x63fd6aff ; unknown opcode/data
0x01c05010:    .word	0x6205ea8c ; unknown opcode/data
0x01c05014:    addi	$at, $s0, 0x6c00
0x01c05018:    .word	0x1a036c01 ; unknown opcode/data
0x01c0501c:    .word	0x65001363 ; unknown opcode/data
0x01c05020:    .word	0xef009705 ; unknown opcode/data
0x01c05024:    .word	0x65006303 ; unknown opcode/data
0x01c05028:    .word	0xd00563fc ; unknown opcode/data
0x01c0502c:    lwr	$zero, -0x4fed($v1)
0x01c05030:    .word	0xd1066207 ; unknown opcode/data
0x01c05034:    .word	0xb6129b20 ; unknown opcode/data
0x01c05038:    .word	0xf300ae80 ; unknown opcode/data
0x01c0503c:    .word	0xedab6d01 ; unknown opcode/data
0x01c05040:    .word	0x6a00f300 ; unknown opcode/data
0x01c05044:    .word	0xed4ded8c ; unknown opcode/data
0x01c05048:    .word	0x6f1ff7ff ; unknown opcode/data
0x01c0504c:    pref	0, -0x1214($s5)
0x01c05050:    .word	0x03cd1a03 ; unknown opcode/data
0x01c05054:    .word	0xb40b6c12 ; unknown opcode/data
0x01c05058:    sdc1	$f23, -0x5360($ra)
0x01c0505c:    .word	0xed6c6b1f ; unknown opcode/data
0x01c05060:    .word	0x1a03cca0 ; unknown opcode/data
0x01c05064:    .word	0x6c1603cd ; unknown opcode/data
0x01c05068:    ldc2	$0, -0x67c0($s1)
0x01c0506c:    lbu	$a2, -0x68f9($t0)
0x01c05070:    .word	0xef009005 ; unknown opcode/data
0x01c05074:    .word	0x65006304 ; unknown opcode/data
0x01c05078:    lb	$zero, 0x5574($t6)
0x01c0507c:    lb	$zero, 0x59ee($t6)
0x01c05080:    lb	$zero, 0x59f0($t6)
0x01c05084:    .word	0xb36b63fb ; unknown opcode/data
0x01c05088:    .word	0x6209b26b ; unknown opcode/data
0x01c0508c:    .word	0xd007d108 ; unknown opcode/data
0x01c05090:    ldc2	$24, -0x4b96($s3)
0x01c05094:    .word	0x6a01b36a ; unknown opcode/data
0x01c05098:    .word	0x4b01c340 ; unknown opcode/data
0x01c0509c:    .word	0x61fbeb8a ; unknown opcode/data
0x01c050a0:    .word	0x9d60b568 ; unknown opcode/data
0x01c050a4:    lwr	$t0, -0xee0($gp)
0x01c050a8:    .word	0x60055c08 ; unknown opcode/data
0x01c050ac:    swl	$t4, -0xee0($fp)
0x01c050b0:    .word	0xb7652602 ; unknown opcode/data
0x01c050b4:    .word	0xb065c740 ; unknown opcode/data
0x01c050b8:    sdc1	$f25, -0x5760($ra)
0x01c050bc:    .word	0xed4c6a1f ; unknown opcode/data
0x01c050c0:    .word	0x1a03c8a0 ; unknown opcode/data
0x01c050c4:    .word	0x6c1203cd ; unknown opcode/data
0x01c050c8:    .word	0x06761a03 ; unknown opcode/data
0x01c050cc:    .word	0x6c026500 ; unknown opcode/data
0x01c050d0:    beqz	$s2, 0x1c0b8e0
0x01c050d4:    .word	0x1a036722 ; unknown opcode/data
0x01c050d8:    ldc2	$0, 0x679($t2)
0x01c050dc:    .word	0x1a036c01 ; unknown opcode/data
0x01c050e0:    .word	0x67221240 ; unknown opcode/data
0x01c050e4:    beq	$s1, $t2, 0x1c0b8f4
0x01c050e8:    .word	0xb159d940 ; unknown opcode/data
0x01c050ec:    bne	$zero, $t2, 0x1c0b8fc
0x01c050f0:    .word	0x1a036500 ; unknown opcode/data
0x01c050f4:    .word	0x6c001240 ; unknown opcode/data
0x01c050f8:    .word	0x6d71a960 ; unknown opcode/data
0x01c050fc:    .word	0xed6cedab ; unknown opcode/data
0x01c05100:    .word	0x6c00f001 ; unknown opcode/data
0x01c05104:    .word	0xef4c6f70 ; unknown opcode/data
0x01c05108:    .word	0xed8d6e10 ; unknown opcode/data
0x01c0510c:    .word	0xededebcb ; unknown opcode/data
0x01c05110:    sdc1	$f0, -0x1294($zero)
0x01c05114:    .word	0xed6d4b10 ; unknown opcode/data
0x01c05118:    .word	0x6a1ff7ff ; unknown opcode/data
0x01c0511c:    lwc2	$0, -0x12b4($t5)
0x01c05120:    .word	0x1a036c13 ; unknown opcode/data
0x01c05124:    .word	0xd20503cd ; unknown opcode/data
0x01c05128:    beq	$s4, $v0, 0x1c0b938
0x01c0512c:    .word	0x1a036c01 ; unknown opcode/data
0x01c05130:    .word	0x6c141047 ; unknown opcode/data
0x01c05134:    .word	0xec4c6c80 ; unknown opcode/data
0x01c05138:    addiu	$s2, $v1, -0x6cfb
0x01c0513c:    .word	0xf008a8c0 ; unknown opcode/data
0x01c05140:    .word	0xedcd6d00 ; unknown opcode/data
0x01c05144:    .word	0xed6c6c12 ; unknown opcode/data
0x01c05148:    .word	0x03cd1a03 ; unknown opcode/data
0x01c0514c:    .word	0x6810a920 ; unknown opcode/data
0x01c05150:    sdc1	$f0, -0x17f5($zero)
0x01c05154:    swc2	$12, 0x6f00($at)
0x01c05158:    sdc1	$f31, -0x1713($ra)
0x01c0515c:    .word	0x6c136d1f ; unknown opcode/data
0x01c05160:    .word	0x03cd1a03 ; unknown opcode/data
0x01c05164:    .word	0xf320ed0c ; unknown opcode/data
0x01c05168:    .word	0x1a036c13 ; unknown opcode/data
0x01c0516c:    .word	0x650002c4 ; unknown opcode/data
0x01c05170:    .word	0x67236b00 ; unknown opcode/data
0x01c05174:    .word	0x1a036c00 ; unknown opcode/data
0x01c05178:    .word	0xd3051337 ; unknown opcode/data
0x01c0517c:    sc	$a1, -0x6cfb($t2)
0x01c05180:    .word	0xf1e04b01 ; unknown opcode/data
0x01c05184:    .word	0x61f67314 ; unknown opcode/data
0x01c05188:    .word	0x6b14f1e0 ; unknown opcode/data
0x01c0518c:    slti	$at, $t8, -0x1685
0x01c05190:    .word	0xec12e8e5 ; unknown opcode/data
0x01c05194:    .word	0x5c09f062 ; unknown opcode/data
0x01c05198:    .word	0x612bd404 ; unknown opcode/data
0x01c0519c:    .word	0x690ef400 ; unknown opcode/data
0x01c051a0:    sdc1	$f31, -0x16f3($ra)
0x01c051a4:    .word	0x6c136d1f ; unknown opcode/data
0x01c051a8:    .word	0x03cd1a03 ; unknown opcode/data
0x01c051ac:    .word	0xf320ed2c ; unknown opcode/data
0x01c051b0:    .word	0x1a036c13 ; unknown opcode/data
0x01c051b4:    .word	0x650002c4 ; unknown opcode/data
0x01c051b8:    .word	0x67036b00 ; unknown opcode/data
0x01c051bc:    .word	0x1a036c00 ; unknown opcode/data
0x01c051c0:    .word	0xd3051337 ; unknown opcode/data
0x01c051c4:    sc	$at, -0x6cfb($v0)
0x01c051c8:    .word	0xf1e04b01 ; unknown opcode/data
0x01c051cc:    .word	0x61f67314 ; unknown opcode/data
0x01c051d0:    .word	0x6e14f1e0 ; unknown opcode/data
0x01c051d4:    sltiu	$at, $s0, -0x1725
0x01c051d8:    lbu	$a0, -0x171b($s0)
0x01c051dc:    .word	0x4d7fed12 ; unknown opcode/data
0x01c051e0:    .word	0xed434d49 ; unknown opcode/data
0x01c051e4:    .word	0xf0046006 ; unknown opcode/data
0x01c051e8:    .word	0x1a036c00 ; unknown opcode/data
0x01c051ec:    .word	0x681002c4 ; unknown opcode/data
0x01c051f0:    .word	0xb61717af ; unknown opcode/data
0x01c051f4:    .word	0x1a03aea0 ; unknown opcode/data
0x01c051f8:    .word	0x6c1303cd ; unknown opcode/data
0x01c051fc:    swl	$zero, -0x4ded($s5)
0x01c05200:    .word	0x03cd1a03 ; unknown opcode/data
0x01c05204:    .word	0xb0136c12 ; unknown opcode/data
0x01c05208:    .word	0xb50a6b02 ; unknown opcode/data
0x01c0520c:    ll	$zero, 0x6c01($a0)
0x01c05210:    .word	0x1a03dd60 ; unknown opcode/data
0x01c05214:    .word	0x6c301034 ; unknown opcode/data
0x01c05218:    .word	0x6f00b10f ; unknown opcode/data
0x01c0521c:    beq	$zero, $v1, 0x1bf59a0
0x01c05220:    .word	0xb1046f01 ; unknown opcode/data
0x01c05224:    lhu	$t1, -0x2620($t8)
0x01c05228:    lbu	$a3, -0x6ef8($zero)
0x01c0522c:    .word	0x6305ef00 ; unknown opcode/data
0x01c05230:    lb	$zero, 0x59c8($t6)
0x01c05234:    lb	$zero, 0x5d3c($t6)
0x01c05238:    lb	$zero, 0x5d1b($t6)
0x01c0523c:    lb	$zero, 0x5d14($t6)
0x01c05240:    lb	$zero, 0x5ac0($t6)
0x01c05244:    lb	$zero, 0x5cf0($t6)
0x01c05248:    lb	$zero, 0x59ee($t6)
0x01c0524c:    lb	$zero, 0x59f2($t6)
0x01c05250:    lb	$zero, 0x5cf8($t6)
0x01c05254:    lb	$zero, 0x599b($t6)
0x01c05258:    .word	0xb50563fd ; unknown opcode/data
0x01c0525c:    .word	0x6205b605 ; unknown opcode/data
0x01c05260:    bgezall	$k0, 0x1c0ba70
0x01c05264:    lhu	$a1, 0x6c09($t8)
0x01c05268:    .word	0x6303ef00 ; unknown opcode/data
0x01c0526c:    lb	$zero, 0x5a00($t6)
0x01c05270:    lb	$zero, 0x5d3c($t6)
0x01c05274:    .word	0x9dc0b507 ; unknown opcode/data
0x01c05278:    jalx	0xbfec81c
0x01c0527c:    .word	0x60039a65 ; unknown opcode/data
0x01c05280:    swc2	$0, -0x259b($at)
0x01c05284:    .word	0xdd806a00 ; unknown opcode/data
0x01c05288:    swc2	$0, -0x259b($at)
0x01c0528c:    .word	0x65006a01 ; unknown opcode/data
0x01c05290:    lb	$zero, 0x5580($t6)
0x01c05294:    sb	$zero, 0x1000($t5)
0x01c05298:    .word	0x9da0b509 ; unknown opcode/data
0x01c0529c:    jalx	0x7fecc24
0x01c052a0:    .word	0x60059b45 ; unknown opcode/data
0x01c052a4:    addiu	$v1, $t0, -0x1272
0x01c052a8:    swc2	$0, -0x24bb($at)
0x01c052ac:    .word	0xb3056a00 ; unknown opcode/data
0x01c052b0:    .word	0xb6036cff ; unknown opcode/data
0x01c052b4:    ldc2	$5, -0x2180($k0)
0x01c052b8:    .word	0x6a01e820 ; unknown opcode/data
0x01c052bc:    lb	$zero, 0x5580($t6)
0x01c052c0:    sb	$zero, 0x1000($t5)
0x01c052c4:    lwr	$at, -0x4cf3($k0)
0x01c052c8:    .word	0x46af3644 ; unknown opcode/data
0x01c052cc:    .word	0xefdbe59d ; unknown opcode/data
0x01c052d0:    swc2	$5, 0x2e01($a3)
0x01c052d4:    .word	0x6d1ff3e0 ; unknown opcode/data
0x01c052d8:    .word	0xec6beb12 ; unknown opcode/data
0x01c052dc:    sdc1	$f0, -0x1393($fp)
0x01c052e0:    sc	$ra, 0x3282($k0)
0x01c052e4:    .word	0xefacb306 ; unknown opcode/data
0x01c052e8:    .word	0xb5069b83 ; unknown opcode/data
0x01c052ec:    andi	$zero, $s6, 0x36e0
0x01c052f0:    swc2	$13, -0x1354($s4)
0x01c052f4:    ldc2	$3, -0x17e0($k0)
0x01c052f8:    lb	$zero, 0x5580($t6)
0x01c052fc:    sb	$at, 0x3000($t5)
0x01c05300:    .word	0xec00ffff ; unknown opcode/data
0x01c05304:    .word	0x620563fd ; unknown opcode/data
0x01c05308:    .word	0xb30bd004 ; unknown opcode/data
0x01c0530c:    .word	0x67449b60 ; unknown opcode/data
0x01c05310:    .word	0xb50a6785 ; unknown opcode/data
0x01c05314:    .word	0x9d0573ff ; unknown opcode/data
0x01c05318:    swc2	$14, 0x6003($k0)
0x01c0531c:    slti	$v1, $t8, 0x6a00
0x01c05320:    bgezl	$t1, 0x1c0bf30
0x01c05324:    .word	0xb4056500 ; unknown opcode/data
0x01c05328:    lhu	$a1, -0x23fb($t8)
0x01c0532c:    .word	0xef009004 ; unknown opcode/data
0x01c05330:    .word	0x65006303 ; unknown opcode/data
0x01c05334:    lb	$zero, 0x5580($t6)
0x01c05338:    sb	$zero, 0x1000($t5)
0x01c0533c:    .word	0xd00563fc ; unknown opcode/data
0x01c05340:    .word	0xd1066207 ; unknown opcode/data
0x01c05344:    sltiu	$a0, $zero, 0x6704
0x01c05348:    .word	0x044d1b03 ; unknown opcode/data
0x01c0534c:    .word	0x67026500 ; unknown opcode/data
0x01c05350:    bltzal	$v1, 0x1c0bf60
0x01c05354:    .word	0xb40f6790 ; unknown opcode/data
0x01c05358:    .word	0xdcc06eff ; unknown opcode/data
0x01c0535c:    .word	0xb00e98a8 ; unknown opcode/data
0x01c05360:    .word	0xdca19860 ; unknown opcode/data
0x01c05364:    .word	0x1a039b20 ; unknown opcode/data
0x01c05368:    .word	0x6c020826 ; unknown opcode/data
0x01c0536c:    .word	0xb60b67a2 ; unknown opcode/data
0x01c05370:    j	0x400680c
0x01c05374:    .word	0x1a036c02 ; unknown opcode/data
0x01c05378:    .word	0x65000767 ; unknown opcode/data
0x01c0537c:    bne	$a1, $s1, 0x1c0bb8c
0x01c05380:    lwr	$zero, 0x6782($v0)
0x01c05384:    lhu	$a3, -0x25e0($t8)
0x01c05388:    lbu	$a1, -0x6efa($zero)
0x01c0538c:    .word	0x6304ef00 ; unknown opcode/data
0x01c05390:    lb	$zero, 0x5580($t6)
0x01c05394:    lb	$zero, 0x5574($t6)
0x01c05398:    lb	$zero, 0x52c5($t6)
0x01c0539c:    .word	0x620963fb ; unknown opcode/data
0x01c053a0:    .word	0xd108d404 ; unknown opcode/data
0x01c053a4:    tlti	$k0, 0x1a03
0x01c053a8:    .word	0x1b03d007 ; unknown opcode/data
0x01c053ac:    .word	0x6500074e ; unknown opcode/data
0x01c053b0:    .word	0x06851a03 ; unknown opcode/data
0x01c053b4:    .word	0x1a036500 ; unknown opcode/data
0x01c053b8:    .word	0x65001555 ; unknown opcode/data
0x01c053bc:    .word	0xb037b636 ; unknown opcode/data
0x01c053c0:    ldc2	$0, -0x4bc9($a2)
0x01c053c4:    lwr	$gp, -0xf80($v1)
0x01c053c8:    .word	0xb137b236 ; unknown opcode/data
0x01c053cc:    .word	0xf080eb8d ; unknown opcode/data
0x01c053d0:    ldc2	$5, -0x2784($v0)
0x01c053d4:    .word	0xb135d82b ; unknown opcode/data
0x01c053d8:    .word	0x6f006d60 ; unknown opcode/data
0x01c053dc:    ldc2	$10, -0x2712($a1)
0x01c053e0:    ldc2	$0, -0x2758($at)
0x01c053e4:    .word	0x1a039404 ; unknown opcode/data
0x01c053e8:    ldc1	$f4, 0x961($s0)
0x01c053ec:    tgeiu	$s3, 0x1a03
0x01c053f0:    .word	0x1a036500 ; unknown opcode/data
0x01c053f4:    .word	0x6500066a ; unknown opcode/data
0x01c053f8:    .word	0xdc40b42d ; unknown opcode/data
0x01c053fc:    .word	0x1a03b42d ; unknown opcode/data
0x01c05400:    .word	0x650007a6 ; unknown opcode/data
0x01c05404:    .word	0x06871a03 ; unknown opcode/data
0x01c05408:    .word	0x1a036500 ; unknown opcode/data
0x01c0540c:    .word	0x6c0014cf ; unknown opcode/data
0x01c05410:    bne	$t2, $t0, 0x1c0bc20
0x01c05414:    .word	0x1a036500 ; unknown opcode/data
0x01c05418:    .word	0x6500069c ; unknown opcode/data
0x01c0541c:    beq	$t1, $v1, 0x1c0bc2c
0x01c05420:    .word	0x1a036782 ; unknown opcode/data
0x01c05424:    .word	0x6c0103dc ; unknown opcode/data
0x01c05428:    .word	0x1a03b423 ; unknown opcode/data
0x01c0542c:    .word	0x65000856 ; unknown opcode/data
0x01c05430:    .word	0xf0109304 ; unknown opcode/data
0x01c05434:    ldc2	$0, 0x6a00($v1)
0x01c05438:    .word	0x1a03d850 ; unknown opcode/data
0x01c0543c:    ldc2	$0, 0x931($at)
0x01c05440:    .word	0xb61e6c01 ; unknown opcode/data
0x01c05444:    .word	0x1a03b71e ; unknown opcode/data
0x01c05448:    .word	0x6d02067d ; unknown opcode/data
0x01c0544c:    .word	0xb61d6c02 ; unknown opcode/data
0x01c05450:    .word	0x1a03b71d ; unknown opcode/data
0x01c05454:    .word	0x67a4067d ; unknown opcode/data
0x01c05458:    .word	0x6d02b71c ; unknown opcode/data
0x01c0545c:    .word	0x1a03b61c ; unknown opcode/data
0x01c05460:    .word	0x6c03067d ; unknown opcode/data
0x01c05464:    .word	0x067e1a03 ; unknown opcode/data
0x01c05468:    .word	0x1a036c01 ; unknown opcode/data
0x01c0546c:    .word	0x6c02067e ; unknown opcode/data
0x01c05470:    .word	0x067e1a03 ; unknown opcode/data
0x01c05474:    .word	0x1a036c03 ; unknown opcode/data
0x01c05478:    .word	0x6500068a ; unknown opcode/data
0x01c0547c:    bltzall	$s4, 0x1c0bc8c
0x01c05480:    .word	0x1a036500 ; unknown opcode/data
0x01c05484:    .word	0x6500069f ; unknown opcode/data
0x01c05488:    lbu	$t0, -0x68f7($t0)
0x01c0548c:    .word	0xef009007 ; unknown opcode/data
0x01c05490:    .word	0x65006305 ; unknown opcode/data
0x01c05494:    movt	$zero, $a1, $fcc1
0x01c05498:    sb	$zero, ($t5)
0x01c0549c:    movt	$zero, $zero, $fcc0
0x01c054a0:    .word	0x00420000 ; unknown opcode/data
0x01c054a4:    .word	0x00200860 ; unknown opcode/data
0x01c054a8:    .word	0x00a50000 ; unknown opcode/data
0x01c054ac:    lb	$zero, 0x5da0($t6)
0x01c054b0:    .word	0x018cba80 ; unknown opcode/data
0x01c054b4:    .word	0x04a62f80 ; unknown opcode/data
0x01c054b8:    lb	$zero, -0xe84($t6)
0x01c054bc:    lb	$zero, -0xe04($t6)
0x01c054c0:    lb	$zero, ($s0)
0x01c054c4:    lb	$zero, ($s0)
0x01c054c8:    lb	$zero, 0x5570($t6)
0x01c054cc:    lb	$zero, 0x280($t6)
0x01c054d0:    .word	0xd00463fd ; unknown opcode/data
0x01c054d4:    .word	0x681ff7ff ; unknown opcode/data
0x01c054d8:    .word	0xf1e0e8ac ; unknown opcode/data
0x01c054dc:    .word	0xed8c6d1f ; unknown opcode/data
0x01c054e0:    andi	$zero, $s3, 0x33a0
0x01c054e4:    swc2	$13, 0x6205($v0)
0x01c054e8:    .word	0x03fd1a03 ; unknown opcode/data
0x01c054ec:    addi	$gp, $s7, 0x6c01
0x01c054f0:    .word	0x67b06c01 ; unknown opcode/data
0x01c054f4:    bgez	$zero, 0x1c0bd04
0x01c054f8:    addi	$s6, $s7, 0x6e00
0x01c054fc:    .word	0x03f91a03 ; unknown opcode/data
0x01c05500:    addi	$gp, $s7, 0x6c01
0x01c05504:    lbu	$a0, -0x68fb($zero)
0x01c05508:    .word	0x6303ef00 ; unknown opcode/data
0x01c0550c:    .word	0x620563fd ; unknown opcode/data
0x01c05510:    bne	$t1, $s4, 0x1c0bd20
0x01c05514:    lhu	$a1, 0x6500($t8)
0x01c05518:    .word	0xef006a01 ; unknown opcode/data
0x01c0551c:    .word	0x65006303 ; unknown opcode/data
0x01c05520:    .word	0xd00463fd ; unknown opcode/data
0x01c05524:    sb	$zero, -0x4ff5($v0)
0x01c05528:    slti	$t5, $s0, 0x6205
0x01c0552c:    .word	0x1a036d00 ; unknown opcode/data
0x01c05530:    .word	0x6c0f1543 ; unknown opcode/data
0x01c05534:    .word	0x02c41a03 ; unknown opcode/data
0x01c05538:    .word	0x6c0f6c01 ; unknown opcode/data
0x01c0553c:    bne	$t2, $v1, 0x1c0bd4c
0x01c05540:    .word	0x6b016d03 ; unknown opcode/data
0x01c05544:    lhu	$a1, -0x3fa0($t8)
0x01c05548:    .word	0xef009004 ; unknown opcode/data
0x01c0554c:    .word	0x65006303 ; unknown opcode/data
0x01c05550:    lb	$zero, 0x5da4($t6)
0x01c05554:    .word	0xb306b205 ; unknown opcode/data
0x01c05558:    ldc2	$0, 0x6c14($s4)
0x01c0555c:    swc2	$10, 0x4a04($s3)
0x01c05560:    swc2	$0, 0x61fb($at)
0x01c05564:    .word	0x65006500 ; unknown opcode/data
0x01c05568:    lb	$zero, 0x5da8($t6)
0x01c0556c:    lb	$zero, 0x5dc4($t6)
0x01c05570:    nop
0x01c05574:    sb	$zero, 0x1014($t5)
0x01c05578:    .word	0x02e48899 ; unknown opcode/data
0x01c0557c:    .word	0x00244000 ; unknown opcode/data
0x01c05580:    .word	0x000000ff ; unknown opcode/data
0x01c05584:    .word	0x00c65d40 ; unknown opcode/data
0x01c05588:    .word	0x73616c46 ; unknown opcode/data
0x01c0558c:    .word	0x72502068 ; unknown opcode/data
0x01c05590:    .word	0x6172676f ; unknown opcode/data
0x01c05594:    .word	0x72656d6d ; unknown opcode/data
0x01c05598:    .word	0x72655620 ; unknown opcode/data
0x01c0559c:    .word	0x6e6f6973 ; unknown opcode/data
0x01c055a0:    .word	0x00003120 ; unknown opcode/data
0x01c055a4:    sb	$zero, ($s0)
0x01c055a8:    sb	$zero, 0x7ffc($s0)
0x01c055ac:    sb	$zero, -0x8000($s0)
0x01c055b0:    sb	$zero, -4($s0)
0x01c055b4:    sb	$at, ($s0)
0x01c055b8:    sb	$at, 0x7ffc($s0)
0x01c055bc:    sh	$a1, -0x5a5b($t5)
0x01c055c0:    .word	0x5a5a5a5a ; unknown opcode/data
0x01c055c4:    .word	0x4f35b7da ; unknown opcode/data
0x01c055c8:    lw	$s5, 0x4c91($s1)
0x01c055cc:    movf	$zero, $zero, $fcc0
0x01c055d0:    .word	0x018cba80 ; unknown opcode/data
0x01c055d4:    sll	$v1, $ra, 0x1c
0x01c055d8:    movf	$zero, $zero, $fcc0
0x01c055dc:    movf	$zero, $zero, $fcc0
0x01c055e0:    nop
0x01c055e4:    nop
0x01c055e8:    nop
0x01c055ec:    movf	$zero, $zero, $fcc0
0x01c055f0:    nop
0x01c055f4:    nop
0x01c055f8:    nop
0x01c055fc:    sll	$a2, $zero, 4
0x01c05600:    sra	$zero, $zero, 0
0x01c05604:    movf	$zero, $zero, $fcc0
0x01c05608:    nop
0x01c0560c:    sll	$zero, $zero, 4
0x01c05610:    .word	0x00000101 ; unknown opcode/data
0x01c05614:    sll	$zero, $at, 0
0x01c05618:    sll	$zero, $at, 0
0x01c0561c:    sll	$zero, $zero, 4
0x01c05620:    sll	$zero, $at, 0
0x01c05624:    sll	$zero, $at, 0
0x01c05628:    nop
0x01c0562c:    jr	$zero
0x01c05630:    srav	$zero, $v1, $zero
0x01c05634:    .word	0xfcfdf7f6 ; unknown opcode/data
0x01c05638:    jr	$zero
0x01c0563c:    .word	0x000003ff ; unknown opcode/data
0x01c05640:    sll	$at, $zero, 0
0x01c05644:    sll	$ra, $at, 0x18
0x01c05648:    .word	0x00050008 ; unknown opcode/data
0x01c0564c:    .word	0x00000101 ; unknown opcode/data
0x01c05650:    sll	$zero, $a1, 0xc
0x01c05654:    movf	$zero, $zero, $fcc0
0x01c05658:    sll	$zero, $a1, 0x10
0x01c0565c:    movf	$zero, $zero, $fcc0
0x01c05660:    sll	$zero, $at, 0
0x01c05664:    movf	$zero, $zero, $fcc0
0x01c05668:    sll	$zero, $at, 0
0x01c0566c:    movf	$zero, $zero, $fcc0
0x01c05670:    sll	$zero, $at, 0
0x01c05674:    movf	$zero, $zero, $fcc0
0x01c05678:    .word	0x00050010 ; unknown opcode/data
0x01c0567c:    movf	$zero, $zero, $fcc0
0x01c05680:    sll	$zero, $a1, 1
0x01c05684:    movf	$zero, $zero, $fcc0
0x01c05688:    sll	$zero, $a1, 0x10
0x01c0568c:    movf	$zero, $zero, $fcc0
0x01c05690:    .word	0x00050008 ; unknown opcode/data
0x01c05694:    .word	0x00000101 ; unknown opcode/data
0x01c05698:    sll	$zero, $at, 0
0x01c0569c:    movf	$zero, $zero, $fcc0
0x01c056a0:    sll	$zero, $v1, 0
0x01c056a4:    movf	$zero, $zero, $fcc0
0x01c056a8:    sll	$zero, $a1, 2
0x01c056ac:    movf	$zero, $zero, $fcc0
0x01c056b0:    sll	$zero, $a1, 2
0x01c056b4:    movf	$zero, $zero, $fcc0
0x01c056b8:    nop
0x01c056bc:    sll	$zero, $at, 0
0x01c056c0:    nop
0x01c056c4:    lsa	$zero, $zero, $zero, 1
0x01c056c8:    sll	$zero, $at, 0
0x01c056cc:    nop
0x01c056d0:    srlv	$zero, $zero, $zero
0x01c056d4:    sll	$zero, $at, 0
0x01c056d8:    nop
0x01c056dc:    nop
0x01c056e0:    sll	$zero, $at, 0
0x01c056e4:    nop
0x01c056e8:    nop
0x01c056ec:    sll	$zero, $at, 0
0x01c056f0:    nop
0x01c056f4:    nop
0x01c056f8:    sll	$zero, $at, 0
0x01c056fc:    nop
0x01c05700:    nop
0x01c05704:    sll	$zero, $at, 0
0x01c05708:    nop
0x01c0570c:    sllv	$zero, $zero, $zero
0x01c05710:    srl	$zero, $v0, 0
0x01c05714:    nop
0x01c05718:    sllv	$zero, $zero, $zero
0x01c0571c:    add	$zero, $zero, $a1
0x01c05720:    nop
0x01c05724:    nop
0x01c05728:    sll	$zero, $at, 0
0x01c0572c:    nop
0x01c05730:    beq	$zero, $s0, 0x1c09734
0x01c05734:    .word	0x40201810 ; unknown opcode/data
0x01c05738:    j	0x202000
0x01c0573c:    j	0x202020
0x01c05740:    nop
0x01c05744:    sc	$zero, -0x2000($a3)
0x01c05748:    nop
0x01c0574c:    nop
0x01c05750:    .word	0x01010100 ; unknown opcode/data
0x01c05754:    nop
0x01c05758:    srav	$zero, $zero, $zero
0x01c0575c:    jal	0x20041a0
0x01c05760:    jal	0x8400000
0x01c05764:    sllv	$zero, $fp, $zero
0x01c05768:    jal	0x5203520
0x01c0576c:    srav	$zero, $zero, $zero
0x01c05770:    srlv	$zero, $zero, $zero
0x01c05774:    jal	0x8406d60
0x01c05778:    movf	$zero, $zero, $fcc0
0x01c0577c:    sra	$zero, $v0, 0
0x01c05780:    movf	$zero, $zero, $fcc0
0x01c05784:    swl	$zero, ($zero)
0x01c05788:    sb	$zero, ($s0)
0x01c0578c:    sb	$zero, ($t4)
0x01c05790:    sb	$t0, ($t4)
0x01c05794:    sb	$zero, ($t0)
0x01c05798:    addi	$t3, $v0, 0x3233
0x01c0579c:    .word	0x636f6c63 ; unknown opcode/data
0x01c057a0:    .word	0x7369206b ; unknown opcode/data
0x01c057a4:    jalx	0x1bdb880
0x01c057a8:    .word	0x6e6f6320 ; unknown opcode/data
0x01c057ac:    jalx	0x59da598
0x01c057b0:    tlt	$v1, $a0, 0x195
0x01c057b4:    .word	0x72706d49 ; unknown opcode/data
0x01c057b8:    .word	0x7265706f ; unknown opcode/data
0x01c057bc:    .word	0x65724620 ; unknown opcode/data
0x01c057c0:    .word	0x73202e71 ; unknown opcode/data
0x01c057c4:    .word	0x696c6163 ; unknown opcode/data
0x01c057c8:    .word	0x6620676e ; unknown opcode/data
0x01c057cc:    jalx	0x5c595c8
0x01c057d0:    st.h	$w25, 0x2c6($t5)
0x01c057d4:    .word	0x6425203a ; unknown opcode/data
0x01c057d8:    nop
0x01c057dc:    .word	0x72706d49 ; unknown opcode/data
0x01c057e0:    .word	0x7265706f ; unknown opcode/data
0x01c057e4:    .word	0x73797320 ; unknown opcode/data
0x01c057e8:    addi	$t5, $v1, 0x6574
0x01c057ec:    .word	0x71657266 ; unknown opcode/data
0x01c057f0:    .word	0x636e6575 ; unknown opcode/data
0x01c057f4:    addiu	$zero, $t1, 0x3a79
0x01c057f8:    .word	0x00000064 ; unknown opcode/data
0x01c057fc:    .word	0x636f6c43 ; unknown opcode/data
0x01c05800:    jalx	0x53c81ac
0x01c05804:    .word	0x64492074 ; unknown opcode/data
0x01c05808:    jalx	0x1d5bc80
0x01c0580c:    addi	$a2, $v1, 0x6f20
0x01c05810:    .word	0x676e6172 ; unknown opcode/data
0x01c05814:    addiu	$zero, $t1, 0x3a65
0x01c05818:    .word	0x00000064 ; unknown opcode/data
0x01c0581c:    .word	0x61766e49 ; unknown opcode/data
0x01c05820:    addi	$a0, $v1, 0x696c
0x01c05824:    .word	0x636f6c63 ; unknown opcode/data
0x01c05828:    jalx	0x5bc81ac
0x01c0582c:    .word	0x64492074 ; unknown opcode/data
0x01c05830:    .word	0x6f6e2820 ; unknown opcode/data
0x01c05834:    .word	0x706f2074 ; unknown opcode/data
0x01c05838:    .word	0x64656e65 ; unknown opcode/data
0x01c0583c:    addiu	$zero, $t1, 0x3a29
0x01c05840:    .word	0x00000064 ; unknown opcode/data
0x01c05844:    .word	0x636f6c43 ; unknown opcode/data
0x01c05848:    jalx	0x53c81ac
0x01c0584c:    .word	0x72462074 ; unknown opcode/data
0x01c05850:    .word	0x65757165 ; unknown opcode/data
0x01c05854:    addi	$t9, $v1, 0x636e
0x01c05858:    addi	$s4, $v1, 0x756f
0x01c0585c:    .word	0x7220666f ; unknown opcode/data
0x01c05860:    .word	0x65676e61 ; unknown opcode/data
0x01c05864:    .word	0x6425203a ; unknown opcode/data
0x01c05868:    nop
0x01c0586c:    .word	0x03197500 ; unknown opcode/data
0x01c05870:    bltzall	$s1, 0x1c00074
0x01c05874:    j	0x5317c00
0x01c05878:    jal	0x1975000
0x01c0587c:    jal	0xb826000
0x01c05880:    beq	$s4, $t8, 0x1bf5084
0x01c05884:    .word	0x018cba80 ; unknown opcode/data
0x01c05888:    .word	0x025317c0 ; unknown opcode/data
0x01c0588c:    .word	0x03197500 ; unknown opcode/data
0x01c05890:    .word	0x04a62f80 ; unknown opcode/data
0x01c05894:    bltzal	$t2, 0x1c131bc
0x01c05898:    bltzall	$s1, 0x1c0009c
0x01c0589c:    bgezl	$s6, 0x1c10fe4
0x01c058a0:    bltzal	$k1, 0x1c188a4
0x01c058a4:    j	0x10f8aac
0x01c058a8:    j	0x5317c00
0x01c058ac:    j	0xa81b248
0x01c058b0:    jal	0x1975000
0x01c058b4:    jal	0xb826000
0x01c058b8:    beq	$s4, $t8, 0x1bf50bc
0x01c058bc:    nop
0x01c058c0:    .word	0x0000003f ; unknown opcode/data
0x01c058c4:    sll	$zero, $at, 0
0x01c058c8:    mfhi	$zero
0x01c058cc:    sll	$v0, $zero, 0
0x01c058d0:    nop
0x01c058d4:    nop
0x01c058d8:    movf	$zero, $zero, $fcc0
0x01c058dc:    lb	$zero, 0x58bc($t6)
0x01c058e0:    .word	0x00400000 ; unknown opcode/data
0x01c058e4:    .word	0x00383000 ; unknown opcode/data
0x01c058e8:    sll	$s2, $a3, 0
0x01c058ec:    sll	$zero, $zero, 8
0x01c058f0:    jalx	0xd95a558
0x01c058f4:    .word	0x42444720 ; unknown opcode/data
0x01c058f8:    nop
0x01c058fc:    addi	$a0, $v0, 0x4d50
0x01c05900:    addi	$s2, $v1, 0x6f66
0x01c05904:    .word	0x5f756d70 ; unknown opcode/data
0x01c05908:    xori	$s0, $t1, 0x3838
0x01c0590c:    .word	0x61724220 ; unknown opcode/data
0x01c05910:    xori	$t0, $s3, 0x636e
0x01c05914:    .word	0x726f5720 ; unknown opcode/data
0x01c05918:    .word	0x6170736b ; unknown opcode/data
0x01c0591c:    sltiu	$s3, $k1, 0x6563
0x01c05920:    jalx	0x1b9a584
0x01c05924:    ori	$s6, $t3, 0x622f
0x01c05928:    jalx	0x995917c
0x01c0592c:    .word	0x616c702f ; unknown opcode/data
0x01c05930:    .word	0x726f6674 ; unknown opcode/data
0x01c05934:    .word	0x64652f6d ; unknown opcode/data
0x01c05938:    .word	0x702f7672 ; unknown opcode/data
0x01c0593c:    .word	0x0000646d ; unknown opcode/data
0x01c05940:    nop
0x01c05944:    addi	$t0, $zero, 0x121
0x01c05948:    nop
0x01c0594c:    lb	$zero, 0x5588($t6)
0x01c05950:    sdc2	$4, -0x5ff($t8)
0x01c05954:    nop
0x01c05958:    nop
0x01c0595c:    nop
0x01c05960:    nop
0x01c05964:    nop
0x01c05968:    nop
0x01c0596c:    nop
0x01c05970:    nop
0x01c05974:    nop
0x01c05978:    nop
0x01c0597c:    sb	$zero, ($s0)
0x01c05980:    sb	$zero, -0x8000($s0)
0x01c05984:    sb	$at, ($s0)
0x01c05988:    sll	$s0, $zero, 0
0x01c0598c:    .word	0x018cba80 ; unknown opcode/data
0x01c05990:    sll	$zero, $zero, 4
0x01c05994:    ori	$s0, $t1, 0xb0a3
0x01c05998:    .word	0x019966f5 ; unknown opcode/data
0x01c0599c:    sll	$zero, $at, 0
0x01c059a0:    tge	$zero, $zero, 0x3b
0x01c059a4:    beql	$zero, $zero, 0x1bf59a8
0x01c059a8:    madd.s	$f26, $f25, $f31, $f0
0x01c059ac:    lwl	$t6, -0x200($a0)
0x01c059b0:    movf	$zero, $zero, $fcc0
0x01c059b4:    .word	0x0000f8a4 ; unknown opcode/data
0x01c059b8:    .word	0x00000249 ; unknown opcode/data
0x01c059bc:    lh	$t6, -0x78ec($k0)
0x01c059c0:    swc1	$f12, -0x5817($ra)
0x01c059c4:    .word	0x00004924 ; unknown opcode/data
0x01c059c8:    nop
0x01c059cc:    srl	$zero, $zero, 0
0x01c059d0:    nop
0x01c059d4:    .word	0x0000ffff ; unknown opcode/data
0x01c059d8:    nop
0x01c059dc:    nop
0x01c059e0:    nop
0x01c059e4:    nop
0x01c059e8:    nop
0x01c059ec:    .word	0x027a1028 ; unknown opcode/data
0x01c059f0:    add	$v0, $k1, $t8
0x01c059f4:    .word	0x0000ffff ; unknown opcode/data
0x01c059f8:    srlv	$zero, $zero, $zero
0x01c059fc:    movf	$zero, $zero, $fcc0
0x01c05a00:    .word	0x000045a7 ; unknown opcode/data
0x01c05a04:    nop
0x01c05a08:    .word	0x01330675 ; unknown opcode/data
0x01c05a0c:    lb	$zero, 0x58fc($t6)
0x01c05a10:    nop
0x01c05a14:    nop
0x01c05a18:    nop
0x01c05a1c:    nop
0x01c05a20:    nop
0x01c05a24:    nop
0x01c05a28:    nop
0x01c05a2c:    nop
0x01c05a30:    nop
0x01c05a34:    nop
0x01c05a38:    nop
0x01c05a3c:    nop
0x01c05a40:    nop
0x01c05a44:    nop
0x01c05a48:    nop
0x01c05a4c:    nop
0x01c05a50:    nop
0x01c05a54:    nop
0x01c05a58:    nop
0x01c05a5c:    nop
0x01c05a60:    nop
0x01c05a64:    nop
0x01c05a68:    nop
0x01c05a6c:    nop
0x01c05a70:    nop
0x01c05a74:    nop
0x01c05a78:    nop
0x01c05a7c:    nop
0x01c05a80:    nop
0x01c05a84:    nop
0x01c05a88:    nop
0x01c05a8c:    nop
0x01c05a90:    nop
0x01c05a94:    nop
0x01c05a98:    nop
0x01c05a9c:    nop
0x01c05aa0:    nop
0x01c05aa4:    nop
0x01c05aa8:    nop
0x01c05aac:    nop
