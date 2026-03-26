<?php
include "dbconfig.php";
include "test.php";   // For encryptEmail() function
session_start();

// 1. Check if user is logged in
if (!isset($_SESSION['email'])) {
    die("❌ Error: You must be logged in to view this page.");
}

// 2. Encrypt the email to match database records
$email = $_SESSION['email'];
$encryptedEmail = encryptEmail($email);

// 3. Fetch the admission number (student ID) from registered_user
$stmt = $conn->prepare("SELECT admission_number FROM registered_user WHERE email = ?");
$stmt->bind_param("s", $encryptedEmail);
$stmt->execute();
$result = $stmt->get_result();
if ($row = $result->fetch_assoc()) {
    $student_id = $row['admission_number'];
    // Store it in session for future use in this page
    $_SESSION['student_id'] = $student_id;
} else {
    die("❌ Error: Student record not found. Please contact support.");
}
$stmt->close();

// Now $student_id is available and the rest of your page can continue
$currentStep = 5; // Assuming Preview/FinalPreview is the final step
include 'header.php';
include 'navbar.php';
// ... rest of the page
?>

<div class="flex-grow flex flex-col items-center justify-start p-4 w-full">

    <div class="glass-card w-full max-w-4xl p-6 md:p-8 mt-4 mb-10 relative overflow-hidden group">
        
        <div class="flex flex-col md:flex-row items-center gap-6 mb-8 border-b glass-divider pb-6 w-full text-center md:text-left">
            <div class="w-16 h-16 glass-icon-bg rounded-full flex items-center justify-center shrink-0">
                <i class="fas fa-file-alt text-3xl"></i>
            </div>
            <div class="flex-1">
                <h2 class="text-3xl font-bold bg-gradient-to-r from-white to-yellow-400 bg-clip-text text-transparent">Final Application Preview</h2>
                <p class="text-sm opacity-80 mt-1">Review all your submitted details carefully</p>
                
                <div class="bg-gradient-to-r from-orange-500 to-yellow-500 text-black px-4 py-2 rounded-xl mt-3 inline-block font-bold border glass-divider shadow-lg">
                    👤 Student ID: <?= htmlspecialchars($student_id) ?>
                </div>
            </div>
        </div>

        <div class="space-y-8">
            
            <!-- Personal Details -->
            <div class="glass-panel rounded-2xl overflow-hidden relative">
                <div class="bg-black/5 dark:bg-white/10 px-6 py-4 flex justify-between items-center border-b glass-divider">
                    <h3 class="font-bold flex items-center gap-2"><i class="fas fa-user text-orange-400"></i> Personal Details</h3>
                </div>
                <div class="p-6 overflow-x-auto">
                    <table class="w-full text-sm text-left">
                        <tbody class="divide-y divide-black/10 dark:divide-white/10">
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70 w-1/3">Student Name</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['student_name'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Father's Name</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['father_name'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Phone Number</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['phone_number'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Alternative Number</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['alternative_number'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Aadhar Number</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['aadhar_number'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Email ID</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['email_id'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">City/Taluk</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['city_taluk'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">State</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['state'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Caste</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['caste'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Category</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['category'] ?? 'Not Provided') ?></td></tr>
                        </tbody>
                    </table>
                </div>
            </div>


            
             <!-- Academic Details-10th -->
            <div class="glass-panel rounded-2xl overflow-hidden relative">
                <div class="bg-black/5 dark:bg-white/10 px-6 py-4 flex justify-between items-center border-b glass-divider">
                    <h3 class="font-bold flex items-center gap-2"><i class="fas fa-book text-orange-400"></i> 10th Details</h3>
                </div>
                <div class="p-6 overflow-x-auto">
                    <table class="w-full text-sm text-left">
                        <tbody class="divide-y divide-black/10 dark:divide-white/10">
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70 w-1/3">Total Marks</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['total_10th_marks'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Max Marks</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['max_10th_marks'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Percentage</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['tenth_percentage'] ?? 'Not Available') ?></td></tr>
                        </tbody>
                    </table>
                </div>
            </div>

             <!-- Academic Details-12th -->
             <div class="glass-panel rounded-2xl overflow-hidden relative">
                <div class="bg-black/5 dark:bg-white/10 px-6 py-4 flex justify-between items-center border-b glass-divider">
                    <h3 class="font-bold flex items-center gap-2"><i class="fas fa-book-open text-orange-400"></i> 12th (PUC) Details</h3>
                </div>
                <div class="p-6 overflow-x-auto">
                    <table class="w-full text-sm text-left">
                        <tbody class="divide-y divide-black/10 dark:divide-white/10">
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70 w-1/3">Physics Marks</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['physics_marks'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Chemistry Marks</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['chemistry_marks'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Maths Marks</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['maths_marks'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Total PCM Marks</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['total_pcm_marks'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Max PCM Marks</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['max_pcm_marks'] ?? 'Not Provided') ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">PCM Percentage</th><td class="py-2 font-medium"><?= htmlspecialchars($_SESSION['pcm_percentage'] ?? 'Not Available') ?></td></tr>
                            <tr>
                                <th class="py-2 pr-4 text-slate-600 dark:text-white/70">Marks Card</th>
                                <td class="py-2 font-medium">
                                    <?php if (!empty($_SESSION['marks_card'])): ?>
                                        <a href="<?= htmlspecialchars($_SESSION['marks_card']) ?>" target="_blank" class="px-3 py-1 bg-white/10 hover:bg-white/20 rounded-md text-xs transition-colors inline-block"><i class="fas fa-external-link-alt"></i> View Marks Card</a>
                                    <?php else: ?>
                                        <span class="text-white/50">Not Uploaded</span>
                                    <?php endif; ?>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>



            <!-- Transport & Hostel Preferences -->
            <div class="glass-panel rounded-2xl overflow-hidden relative">
                <div class="bg-black/5 dark:bg-white/10 px-6 py-4 flex justify-between items-center border-b glass-divider">
                    <h3 class="font-bold flex items-center gap-2"><i class="fas fa-bus text-orange-400"></i> Transport & Hostel Preferences</h3>
                </div>
                <div class="p-6 overflow-x-auto">
                    <table class="w-full text-sm text-left">
                        <tbody class="divide-y divide-black/10 dark:divide-white/10">
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70 w-1/3">Transport Required</th><td class="py-2 font-medium"><?= ($_SESSION['transport_required'] ?? '') == 'yes' ? 'Yes' : 'No' ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Hostel Required</th><td class="py-2 font-medium"><?= ($_SESSION['hostel_required'] ?? '') == 'yes' ? 'Yes' : 'No' ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Studied 7 Years in Karnataka</th><td class="py-2 font-medium"><?= ($_SESSION['studied_7_years'] ?? '') == 'yes' ? 'Yes' : 'No' ?></td></tr>
                            <tr><th class="py-2 pr-4 text-slate-600 dark:text-white/70">Acknowledgment</th><td class="py-2 font-medium"><?= (($_SESSION['agreed_terms'] ?? '') == 'yes') ? '<i class="fas fa-check text-green-400"></i> Acknowledged' : '<i class="fas fa-times text-red-400"></i> Not Acknowledged' ?></td></tr>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <!-- Document Uploads -->
            <div class="glass-panel rounded-2xl overflow-hidden relative">
                <div class="bg-black/5 dark:bg-white/10 px-6 py-4 flex justify-between items-center border-b glass-divider">
                    <h3 class="font-bold flex items-center gap-2"><i class="fas fa-folder-open text-orange-400"></i> Uploaded Documents</h3>
                </div>
                <div class="p-6 overflow-x-auto">
                    <table class="w-full text-sm text-left">
                        <tbody class="divide-y divide-black/10 dark:divide-white/10">
                            <tr>
                                <th class="py-2 pr-4 text-slate-600 dark:text-white/70 w-1/3">Aadhar Card</th>
                                <td class="py-2 font-medium">
                                    <?php if (!empty($_SESSION['aadhar_card'])): ?>
                                        <a href="uploads/<?= htmlspecialchars($_SESSION['aadhar_card']) ?>" target="_blank" class="px-3 py-1 bg-white/10 hover:bg-white/20 rounded-md text-xs transition-colors inline-block"><i class="fas fa-external-link-alt"></i> View</a>
                                    <?php else: ?>
                                        <span class="text-white/50">Not Uploaded</span>
                                    <?php endif; ?>
                                </td>
                            </tr>
                            <tr>
                                <th class="py-2 pr-4 text-slate-600 dark:text-white/70">SSLC Marks Card</th>
                                <td class="py-2 font-medium">
                                    <?php if (!empty($_SESSION['sslc_marks_card'])): ?>
                                        <a href="uploads/<?= htmlspecialchars($_SESSION['sslc_marks_card']) ?>" target="_blank" class="px-3 py-1 bg-white/10 hover:bg-white/20 rounded-md text-xs transition-colors inline-block"><i class="fas fa-external-link-alt"></i> View</a>
                                    <?php else: ?>
                                        <span class="text-white/50">Not Uploaded</span>
                                    <?php endif; ?>
                                </td>
                            </tr>
                            <tr>
                                <th class="py-2 pr-4 text-slate-600 dark:text-white/70">Income & Caste Certificate</th>
                                <td class="py-2 font-medium">
                                    <?php if (!empty($_SESSION['caste_income'])): ?>
                                        <a href="uploads/<?= htmlspecialchars($_SESSION['caste_income']) ?>" target="_blank" class="px-3 py-1 bg-white/10 hover:bg-white/20 rounded-md text-xs transition-colors inline-block"><i class="fas fa-external-link-alt"></i> View</a>
                                    <?php else: ?>
                                        <span class="text-white/50">Not Uploaded</span>
                                    <?php endif; ?>
                                </td>
                            </tr>
                            <tr>
                                <th class="py-2 pr-4 text-slate-600 dark:text-white/70">Passport Size Photo</th>
                                <td class="py-2 font-medium">
                                    <?php if (!empty($_SESSION['passport_photo'])): ?>
                                        <a href="uploads/<?= htmlspecialchars($_SESSION['passport_photo']) ?>" target="_blank" class="px-3 py-1 bg-white/10 hover:bg-white/20 rounded-md text-xs transition-colors inline-block"><i class="fas fa-external-link-alt"></i> View</a>
                                    <?php else: ?>
                                        <span class="text-white/50">Not Uploaded</span>
                                    <?php endif; ?>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="pt-6 border-t glass-divider flex justify-center mt-6">
                <button type="button" onclick="window.print()" class="px-8 py-3 rounded-xl btn-back-glass transition-all font-bold shadow-lg flex items-center justify-center gap-2">
                    <i class="fas fa-print"></i> Print Details
                </button>
            </div>

        </div>
    </div>
</div>

<?php include 'footer.php'; ?>
