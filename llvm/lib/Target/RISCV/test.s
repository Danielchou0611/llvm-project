	.attribute	4, 16
	.attribute	5, "rv32i2p1"
	.file	"test.ll"
	.text
	.globl	test_myadd                      # -- Begin function test_myadd
	.p2align	2
	.type	test_myadd,@function
test_myadd:                             # @test_myadd
	.cfi_startproc
# %bb.0:
	myadd	a0, a0, a1
	ret
.Lfunc_end0:
	.size	test_myadd, .Lfunc_end0-test_myadd
	.cfi_endproc
                                        # -- End function
	.globl	test_addshift                   # -- Begin function test_addshift
	.p2align	2
	.type	test_addshift,@function
test_addshift:                          # @test_addshift
	.cfi_startproc
# %bb.0:
	addshift	a0, a0, a1
	ret
.Lfunc_end1:
	.size	test_addshift, .Lfunc_end1-test_addshift
	.cfi_endproc
                                        # -- End function
	.globl	test_addimm                     # -- Begin function test_addimm
	.p2align	2
	.type	test_addimm,@function
test_addimm:                            # @test_addimm
	.cfi_startproc
# %bb.0:
	addimm	a0, a0, 100
	ret
.Lfunc_end2:
	.size	test_addimm, .Lfunc_end2-test_addimm
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
