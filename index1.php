<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

session_start();
require_once "dbconfig.php";
require_once "test.php";

if (!isset($_SESSION['email'])) {
    header("Location: index.php");
    exit();
}

$email = $_SESSION['email'];
$encryptedEmail = encryptEmail($email);

/* ===== FETCH PROGRESS & COMPLETENESS ===== */
$completedSteps = 0;

// 1. Check personal details
$stmt1 = $conn->prepare("SELECT 1 FROM personal_detail WHERE email=?");
if ($stmt1) {
    $stmt1->bind_param("s", $encryptedEmail);
    $stmt1->execute();
    $stmt1->store_result();
    if ($stmt1->num_rows > 0)
        $completedSteps++;
    $stmt1->close();
}

// 2. Check education details
$stmt2 = $conn->prepare("SELECT 1 FROM education_details WHERE email=?");
if ($stmt2) {
    $stmt2->bind_param("s", $email);
    $stmt2->execute();
    $stmt2->store_result();
    if ($stmt2->num_rows > 0)
        $completedSteps++;
    $stmt2->close();
}

// 3. Check other information
$stmt3 = $conn->prepare("SELECT 1 FROM other_information WHERE email=?");
if ($stmt3) {
    $stmt3->bind_param("s", $email);
    $stmt3->execute();
    $stmt3->store_result();
    if ($stmt3->num_rows > 0)
        $completedSteps++;
    $stmt3->close();
}

// 4. Check admission info
$stmt4 = $conn->prepare("SELECT 1 FROM admission_info WHERE email=?");
if ($stmt4) {
    $stmt4->bind_param("s", $email);
    $stmt4->execute();
    $stmt4->store_result();
    // For progress, we just track the 4 forms
    if ($stmt4->num_rows > 0 && $completedSteps == 3)
        $completedSteps++;
    $stmt4->close();
}

// 5. Check if finally submitted
$stmt = $conn->prepare("SELECT is_final_submitted, name FROM registered_user WHERE email=?");
$stmt->bind_param("s", $encryptedEmail);
$stmt->execute();
$result = $stmt->get_result();
$row = $result->fetch_assoc();
$stmt->close();

$locked = ($row && $row['is_final_submitted'] == 1);
if ($locked)
    $completedSteps = 4;

$totalSteps = 4;
$progressPercent = ($completedSteps / $totalSteps) * 100;
$userName = $row['name'] ?? 'Student';

// Dynamic Greeting
$hour = date('H');
$greeting = 'Good Evening';
if ($hour < 12)
    $greeting = 'Good Morning';
elseif ($hour < 17)
    $greeting = 'Good Afternoon';

include 'header.php';
include 'navbar.php';
?>

<div class="flex-grow flex items-center justify-center p-4">
    <div class="w-full max-w-4xl relative z-10">

        <!-- Welcome Header -->
        <div class="mb-8 text-center sm:text-left">
            <h2 class="text-3xl font-bold flex items-center justify-center sm:justify-start gap-3">
                <i class="fas fa-circle-user text-slate-400 dark:text-white/40"></i>
                <?= $greeting ?>, <span class="text-yellow-600 dark:text-yellow-300"><?= htmlspecialchars($userName) ?>!</span>
            </h2>
            <p class="opacity-80 mt-2">Welcome to your SSFGC Candidate Dashboard.</p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">

            <!-- Progress Card -->
            <div
                class="glass-card p-6 flex flex-col items-center justify-center col-span-1 md:col-span-1 border-t-4 border-t-yellow-400">
                <h3 class="font-semibold mb-6 uppercase tracking-wider text-sm opacity-90">Profile Completeness</h3>

                <div class="relative w-32 h-32 flex items-center justify-center">
                    <svg class="w-full h-full transform -rotate-90">
                        <circle cx="64" cy="64" r="56" class="stroke-current text-slate-200 dark:text-white/20"
                            stroke-width="12" fill="none" />
                        <circle cx="64" cy="64" r="56"
                            class="stroke-current text-green-500 dark:text-green-400 transition-all duration-1000 ease-out"
                            stroke-width="12" fill="none" stroke-linecap="round" stroke-dasharray="351.858"
                            stroke-dashoffset="<?= 351.858 - (351.858 * $progressPercent) / 100 ?>" />
                    </svg>
                    <div class="absolute inset-0 flex items-center justify-center flex-col">
                        <span class="text-2xl font-bold"><?= round($progressPercent) ?>%</span>
                    </div>
                </div>

                <p class="text-xs mt-4 opacity-70 text-center">
                    <?= $completedSteps ?> of <?= $totalSteps ?> steps completed.
                </p>
            </div>

            <!-- Actions Card -->
            <div class="glass-card p-6 flex flex-col justify-between col-span-1 md:col-span-2">
                <div>
                    <h3 class="font-semibold mb-4 text-lg">Application Status</h3>

                    <?php if ($locked): ?>
                        <div class="bg-green-500/20 border border-green-500/50 rounded-xl p-4 flex items-start gap-4 mb-6">
                            <div class="bg-green-500/30 p-2 rounded-full mt-1">
                                <i class="fas fa-check text-green-400"></i>
                            </div>
                            <div>
                                <h4 class="font-bold text-green-100">Submitted Successfully</h4>
                                <p class="text-sm opacity-90 text-green-50 mt-1">Your application is under review. Please
                                    wait for further updates from us.</p>
                            </div>
                        </div>
                    <?php else: ?>
                        <div
                            class="bg-yellow-50 dark:bg-yellow-500/20 border border-yellow-200 dark:border-yellow-500/50 rounded-xl p-4 flex items-start gap-4 mb-6">
                            <div class="bg-yellow-100 dark:bg-yellow-500/30 p-2 rounded-full mt-1">
                                <i class="fas fa-clock text-yellow-600 dark:text-yellow-400"></i>
                            </div>
                            <div>
                                <h4 class="font-bold text-yellow-800 dark:text-yellow-100">Action Required</h4>
                                <p class="text-sm text-yellow-700 dark:text-yellow-50 mt-1">You have pending sections in
                                    your application. Complete them to submit.</p>
                            </div>
                        </div>
                    <?php endif; ?>
                </div>

                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 mt-auto">
                    <?php if ($locked): ?>
                        <a href="download.php"
                            class="py-3 px-4 rounded-xl btn-gradient flex items-center justify-center gap-2 shadow-lg font-medium text-black sm:col-span-2">
                            <i class="fas fa-download"></i>
                            Download Receipt
                        </a>
                    <?php else: ?>
                        <a href="personal_details.php"
                            class="py-3 px-4 rounded-xl btn-gradient flex items-center justify-center gap-2 shadow-lg font-medium text-black sm:col-span-2">
                            <i class="fas fa-edit"></i>
                            <?= $completedSteps > 0 ? 'Continue Application' : 'Start Application' ?>
                        </a>
                    <?php endif; ?>
                </div>

            </div>

        </div>

        <!-- Important Notice Banner (Replacing Marquee) -->
        <div class="mt-6 glass-panel rounded-xl p-4 text-sm flex items-center gap-3">
            <div class="text-blue-400 bg-blue-400/20 w-8 h-8 rounded-full flex items-center justify-center shrink-0">
                <i class="fas fa-info-circle"></i>
            </div>
            <p class="opacity-90">For any admission related queries or technical assistance, please contact our support
                desk at <strong class="text-black dark:text-white">7259256789</strong>.</p>
        </div>

    </div>
</div>

<?php include 'footer.php'; ?>