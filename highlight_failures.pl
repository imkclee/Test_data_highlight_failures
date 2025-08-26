#!/usr/bin/perl
use strict;
use warnings;
use Text::CSV;
use Excel::Writer::XLSX;

# 檢查輸入參數
my $csv_file = shift @ARGV or die "Usage: $0 input.csv\n";

# 自動轉換輸出檔名為 .xlsm
(my $xlsx_file = $csv_file) =~ s/\.csv$/.xlsx/i;

open my $fh, "<:encoding(utf8)", $csv_file or die "Can't open $csv_file: $!";

my $csv = Text::CSV->new({ binary => 1, auto_diag => 1 });

# 建立 Excel
my $workbook  = Excel::Writer::XLSX->new($xlsx_file);
my $worksheet = $workbook->add_worksheet("TestData");

# 格式
my $header_fmt = $workbook->add_format(bold => 1, bg_color => 'yellow');
my $normal_header = $workbook->add_format(bold => 1);   # 普通粗體
my $fail_fmt   = $workbook->add_format(color => 'red'); # 紅色字
my $normal_fmt = $workbook->add_format(color => 'black');

my @header;
my $rownum = 0;

# 用來記錄哪些 die 欄位有 fail
my %fail_in_col;

while (my $row = $csv->getline($fh)) {
    if ($rownum == 0) {
        # 存表頭
        @header = @$row;
        $rownum++;
        next;
    }

    my ($testnum, $testname, $unit, $low, $high, @values) = @$row;

    # 寫前五欄
    $worksheet->write($rownum, 0, $testnum,  $normal_fmt);
    $worksheet->write($rownum, 1, $testname, $normal_fmt);
    $worksheet->write($rownum, 2, $unit,     $normal_fmt);
    $worksheet->write($rownum, 3, $low,      $normal_fmt);
    $worksheet->write($rownum, 4, $high,     $normal_fmt);

    my $c = 5;
    foreach my $val (@values) {
        if ($val ne "" && $val !~ /NA/i) {
            if ($low ne "" && $high ne "" && ($val < $low || $val > $high)) {
                $worksheet->write($rownum, $c, $val, $fail_fmt);
                $fail_in_col{$c} = 1;   # 紀錄此欄有 fail
            } else {
                $worksheet->write($rownum, $c, $val, $normal_fmt);
            }
        } else {
            $worksheet->write($rownum, $c, $val, $normal_fmt);
        }
        $c++;
    }

    $rownum++;
}

# 回頭補寫表頭
for my $c (0 .. $#header) {
    if ($fail_in_col{$c}) {
        $worksheet->write(0, $c, $header[$c], $header_fmt);
    } else {
        $worksheet->write(0, $c, $header[$c], $normal_header);
    }
}

close $fh;
$workbook->close;

print "Excel report generated: $xlsx_file\n";
