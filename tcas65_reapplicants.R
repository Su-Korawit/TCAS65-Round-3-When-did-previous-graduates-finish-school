# TCAS65 Round 3: Applicants by graduation year
# Source: myTCAS, statistics announced 13 May 2022, p. 2
# https://assets.mytcas.com/d/TCAS65-demo-round-3-action-17may65.pdf
# ตารางนี้บอกปีจบการศึกษา ส่วนประวัติการสมัครหรือเข้าเรียนมหาวิทยาลัยต้องใช้ข้อมูลเพิ่มเติม

# 1. Data
years_before_current <- c("0", "1", "2", "3+")
applicants <- c(85187, 19949, 4220, 2634)

# 2. Statistics + Vectorization
# เทียบภายในกลุ่มที่จบก่อนรุ่นปัจจุบัน (ปีการศึกษา 2564)
older_count <- sum(applicants[years_before_current != "0"])
one_year <- sum(applicants[years_before_current == "1"])
groups <- c(one_year, older_count - one_year)
percent <- groups / older_count * 100
cat(sprintf("TCAS65 รอบ 3 มีผู้สมัครที่จบก่อนรุ่นปัจจุบัน %s คน\n",
            format(older_count, big.mark = ",")))
cat(sprintf("ในกลุ่มนี้ %s คน (%.2f%%) จบก่อนหนึ่งปีการศึกษา\n",
            format(one_year, big.mark = ","), percent[1]))

# 3. Visualization
labels <- c("1 year earlier", "2 or more years earlier")
output_dir <- if (dir.exists("usecase")) "usecase" else "."
output <- file.path(output_dir, "tcas65_reapplicants.png")

png(output, width = 1000, height = 650, res = 120)
positions <- barplot(percent,
    names.arg = labels, col = c("#4E79A7", "#E15759"),
    main = "TCAS65 Round 3: When did previous graduates finish school?",
    ylab = "Share of previous graduates (%)", ylim = c(0, 100))
text(positions, percent + 4, labels = sprintf("%.2f%%", percent))
invisible(dev.off())

cat("\nChart saved:", output, "\n")
