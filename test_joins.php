<?php
require 'dbconfig.php';
ob_start();

$query2 = "SELECT 
    ru.admission_no,
    ru.email,
    pd.student_name,
    pd.mobile_no1,
    ai.degree,
    ai.hostel_required,
    ed.twelfth_percentage
FROM registered_user ru
LEFT JOIN personal_detail pd ON CAST(ru.email AS CHAR) = pd.email
LEFT JOIN admission_info ai ON CAST(ru.email AS CHAR) = ai.email
LEFT JOIN education_details ed ON CAST(ru.email AS CHAR) = ed.email
LIMIT 5";

$r = $conn->query($query2);
if ($r) {
    echo "Query OK, rows: ".$r->num_rows."\n";
    while($row=$r->fetch_assoc()) {
        echo "  --- ROW ---\n";
        foreach($row as $k=>$v) echo "  $k = ".var_export($v,true)."\n";
    }
} else {
    echo "QUERY FAILED: ".$conn->error."\n";
}

$output = ob_get_clean();
file_put_contents('debug_output2.txt', $output);
echo "Output written to debug_output2.txt\n";
?>
