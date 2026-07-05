import struct
import capstone

def get_reg_name(reg_idx):
    regs = ["zero", "at", "v0", "v1", "a0", "a1", "a2", "a3",
            "t0", "t1", "t2", "t3", "t4", "t5", "t6", "t7",
            "s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7",
            "t8", "t9", "k0", "k1", "gp", "sp", "fp", "ra"]
    return regs[reg_idx] if reg_idx < 32 else f"${reg_idx}"

def decode_xcpu(val):
    opcode = val >> 26
    rs = (val >> 21) & 0x1f
    rt = (val >> 16) & 0x1f
    rd = (val >> 11) & 0x1f
    shamt = (val >> 6) & 0x1f
    funct = val & 0x3f

    if opcode == 0:
        if funct == 0x1c:
            return f"madd\t${get_reg_name(rs)}, ${get_reg_name(rt)}"
        elif funct == 0x1d:
            return f"maddu\t${get_reg_name(rs)}, ${get_reg_name(rt)}"
        elif funct == 0x1e:
            return f"msub\t${get_reg_name(rs)}, ${get_reg_name(rt)}"
        elif funct == 0x1f:
            return f"mult\t${get_reg_name(rs)}, ${get_reg_name(rt)}"

    return None

def parse_and_disasm(filename):
    with open(filename, 'rb') as f:
        sig = f.read(3)
        unk = f.read(2)

        md32 = capstone.Cs(capstone.CS_ARCH_MIPS, capstone.CS_MODE_MIPS32 | capstone.CS_MODE_LITTLE_ENDIAN)
        md32.skipdata = True

        idx = 0
        while True:
            marker = f.read(1)
            if not marker:
                break
            addr_bytes = f.read(4)
            if len(addr_bytes) < 4:
                break
            addr = struct.unpack('<I', addr_bytes)[0]
            size_bytes = f.read(2)
            if len(size_bytes) < 2:
                break
            size = struct.unpack('<H', size_bytes)[0]
            data = f.read(size)
            if len(data) < size:
                break

            print(f"; Block {idx}: Marker 0x{marker.hex()}, Addr 0x{addr:08x}, Size 0x{size:04x} ({size} bytes)")

            offset = 0
            while offset < len(data):
                chunk = data[offset:offset+4]
                if len(chunk) < 4:
                    print(f"0x{addr+offset:08x}:    .byte\t" + ", ".join(f"0x{b:02x}" for b in chunk))
                    break

                val = struct.unpack('<I', chunk)[0]
                xcpu_inst = decode_xcpu(val)

                if xcpu_inst:
                    print(f"0x{addr+offset:08x}:    {xcpu_inst}")
                else:
                    inst = list(md32.disasm(chunk, addr + offset))
                    if inst:
                        i = inst[0]
                        if i.mnemonic == ".byte":
                            print(f"0x{i.address:08x}:    .word\t0x{val:08x} ; unknown opcode/data")
                        else:
                            print(f"0x{i.address:08x}:    {i.mnemonic}\t{i.op_str}")
                    else:
                        print(f"0x{addr+offset:08x}:    .word\t0x{val:08x} ; un-disassembled")
                offset += 4
            idx += 1

parse_and_disasm('loaders/8809_00400000_usb.fp')
