# gen_coeff_bin64.py
# 生成 2048 个 64-bit 二进制系数（从 0 到 2047），写入 coefficients.txt
import os

def main():
    
    base_dir = os.path.dirname(os.path.abspath(__file__))
    output_file = os.path.join(base_dir, "poly_in.txt")
    
    with open(output_file, "w") as f:
        for i in range(2048):
            # 转换为64位二进制字符串（前补0）
            bin_str = format(i, '064b')
            f.write(bin_str + "\n")

    print(f"✅ 已生成 {output_file}，包含 2048 个 64-bit 二进制系数。")

if __name__ == "__main__":
    main()
