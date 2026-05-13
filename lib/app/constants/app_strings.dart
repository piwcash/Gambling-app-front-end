import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/models/onboard_model.dart';

abstract class AppStrings {
  static const String userNetworkImg =
      "https://images.unsplash.com/photo-1701615004837-40d8573b6652?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTZ8fHVzZXJ8ZW58MHx8MHx8fDA%3D";

  static const String userImageUrl =
      "https://media.istockphoto.com/id/1350701180/photo/woman-cleaning-floor-with-mop.jpg?s=612x612&w=0&k=20&c=xZBxsNd-qIFKOcyMywRGIV2u9bp-HuWZSAk_OaWwzKc=";
  static const unknownError = 'Unknow error! Please try again after some time.';
  static const connectionTimeout =
      'Connection timeout. Please try again after some time.';
  static const noConnection = 'No connection. Please turn on your internet!';
  static const unauthorize = 'Unauthorize. Please login again!';

  static const String appName = 'Capture Pro';
  static const String fontFamilyRocGrotesk = 'RocGrotesk';
  static const String askTheCommunity = 'Ask the Community';
  static const String addAnswer = 'Add Answer';
  static const String answer = 'Answer';

  static const String fontFamilySFPro = 'SFPro';
  static const String askHere = 'Ask here...';
  static const String fontFamilyUrbanist = 'Urbanist';
  static const String fontFamilyChivo = 'Chivo';
  static const String ok = 'Ok';
  static const String error = 'Error';
  static const String noInternet = 'No internet. Please try again later.';
  static const String logOut = 'Log out';
  static const String retry = 'Retry';
  static const String somethingWentWrong = 'Something went wrong.';
  static const String home = 'Home';
  static const String bids = 'Bids';
  static const String bidDetail = 'Bids Details';

  static const String myJobs = 'My Jobs';

  static const String inbox = 'Inbox';
  static const String more = 'More';
  static const String earningOverview = 'Earnings Overview';

  static const String prosRecentlyView = "Pros you recently viewed ";

  static const emailAddress = 'Email Address';
  static const address = 'Address';
  static const title = 'Title';
  static const enterTitle = 'Enter title';

  static const oldPassword = 'Old Password';
  static const newPassword = 'New Password';
  static const confirmPasswords = 'Confirm Password';

  static const mobileNumber = 'Mobile Number';
  static const SubsciptionPlan = 'Subscription Plan';
  static const String emailOrMobile = '$emailAddress or $mobileNumber';
  static const String cantBeEmpty = "can't be empty.";
  static const String fieldCantBeEmpty = 'Field $cantBeEmpty';
  static const String numberCantBeEmpty = '$emailOrMobile $cantBeEmpty';
  static const String emailCantBeEmpty = 'Email $cantBeEmpty';
  static const String enterValid = 'Please enter a valid';
  static const String enterValidNumber = '$enterValid $mobileNumber.';
  static const String enterValidEmail = '$enterValid email.';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm $password';
  static const String enterPassword = 'Enter $password';
  static const String passwordCantBeEmpty = '$password $cantBeEmpty';
  static const String passwordValidation =
      '$password must be at least 8 characters long.';
  static const confirmPasswordValidation =
      '$password and Confirm password should be same.';
  static const otpValidation = 'Invalid OTP';
  static const gallery = 'Gallery';
  static const camera = 'Camera';
  static const mobile = 'Mobile';
  static const from = 'From';
  static const to = 'To';
  static const success = 'Success';
  static const getStarted = 'Get Stated';
  static const next = 'Next';
  static const continues = 'Continue';

  static const skip = 'Skip';
  static const signin = 'Sign In';
  static const rememberMe = 'Remember me';
  static const chooseYourInterface = 'Choose Your Interface';
  static const chooseYourInterfaceSubtitle =
      'Select how you want to use Capture Pro';

  static const findAProfessional = 'Find a Professional';
  static const findAProfessionalDesc =
      'Post jobs and hire skilled professionals for your projects';
  static const continueAsCustomer = 'Continue as Customer';

  static const offerYourServices = 'Offer Your Services';
  static const offerYourServicesDesc =
      'Find work opportunities and grow your professional business';
  static const continueAsPro = 'Continue as Pro';

  static const welcomeTo = 'Welcome to Capture';
  static const capturePro = ' Pro';
  static const heyEnterYourDetails =
      'Hey, Enter your details to get sign in to\nyour account';
  static const enterPswd = 'Enter password';
  static const exampleCom = 'example@gmail.com';
  static const writeMessage = "Write a message";

  static const enterOldPassword = 'Enter old password';
  static const enterConfirmPassword = 'Confirm new password';

  static const forgotPswd = 'Forgot Password?';
  static const orLoginWith = 'Or login with';
  static const dontHaveAccount = "Don’t have an account?";
  static const createNow = ' Create now';
  static const letGetStarted = "Let’s get started";
  static const enterDetailsToRegister =
      'Enter your details to register and start\nconnecting with vendors and attendees.';
  static const singUp = 'Sign Up';
  static const changeOrder = 'Change order';
  static const change = 'Change';

  static const alreadyHaveAccount = 'Already have an account? ';
  static const login = 'Login';
  static const submit = 'Submit';
  static const send = 'Send';

  static const submitJobs = 'Submit Job';

  static const forgotPswd2 = 'Forgot password?';
  static const enterRegisterEmail =
      'Enter your registered email address to\nrecover your password.';
  static const otpVerification = 'OTP Verifications ';
  static const enterTheCodeSent =
      'Enter the code sent to your registered email\nto reset your password.';
  static const didntReceiveOtp = "Didn’t receive OTP? ";
  static const resendOtp = 'Resend OTP';
  static const verify = 'Verify';
  static const createNewPswd = 'Create new password';
  static const yourNewPswdMustBe =
      'Your new password must be unique from\nthose previously used';
  static const requestBooking = 'Request Booking';
  static const completeYourProfile = 'Complete your Profile';
  static const letsStartWithYourBasicInfo =
      'Let\'s start with your basic information';
  static const fullName = 'Full name';
  static const enterFullName = 'Enter full name';
  static const phoneNumber = 'Phone number ';
  static const enterPhoneNumber = 'Enter phone number ';
  static const experience = 'Experience';
  static const enterExperience = 'Enter your experience';
  static const aboutDescription = 'About / Description';
  static const tellUsAboutYourself = 'Tell us about yourself and your work...';
  static const nextStep = 'Next Step';

  static const accountInfo = 'Account Info';
  static const messageRequest = "Message Requests";

  static const businessDetails = 'Business Details';
  static const businessInformation = 'Business Information';
  static const tellUsAboutYourBusiness = 'Tell us about your business';
  static const businessName = 'Business name';
  static const enterv = 'Enter business name';
  static const role = 'Role';
  static const hourlyRate = 'Hourly/ daily rate';
  static const hourlyRatetext = '\$ 0.0';
  static const licenceContractor =
      'Licensed contractor with portfolio of modern kitchen designs. Flexible schedule and competitive pricing.';

  static const enterRole = 'Select role';
  static const category = 'Category';
  static const subCategories = 'Sub Category';
  static const enterCategories = 'Enter category';

  static const categories = 'Categories ';
  static const amount = 'Amount';
  static const enterAmount = 'Enter Amount';

  static const completeAt = 'Complete At';

  static const offeredPrices = "Offered Prices";

  static const enterCategory = 'Enter category';
  static const location = 'Location';
  static const question = 'Question';
  static const enterQuestion = 'Enter Question';
  static const enterAnswer = 'Enter Answer';

  static const handyman = 'Handyman';
  static const min = 'Minimum';
  static const max = 'Maximum *';
  static const deadline = 'Deadline/Timeline *';
  static const pickDeadline = 'Pick a deadline';
  static const deadlined = 'Deadline';

  static const hourlyDailyRate = 'Hourly/ daily rate';
  static const selectCategory = 'Select category';
  static const subCategory = 'Sub category';
  static const enterSubCategory = 'Select sub category';
  static const enterServiceArea = 'Enter service area ';

  static const serviceArea = 'Service Area';
  static const selectSubCategory = 'Select sub category';
  static const bsunessDescription = 'Business Description';
  static const describeYourServices =
      'Describe your services, specializations, and what makes your business unique...';
  static const licenseAndInsuranceVerification =
      'License & Insurance Verification';
  static const licenseAndInsurance = 'License & Insurance';

  static const thisInfoBuild = 'This information builds trust with customers';
  static const professionalLicense = 'Professional License';
  static const clickToUploadLicense = 'Click to upload license document';
  static const licenseFileTypes = 'PDF, JPG, or PNG (Max 10MB)';
  static const licenseNumber = 'License Number ';
  static const issuingState = 'Issuing State ';
  static const expirationDate = 'Expiration Date ';
  static const mmddyyyy = 'mm/dd/yyyy';
  static const liabilityInsurance = 'Liability Insurance';
  static const insuranceCertificate = 'Insurance Certificate ';
  static const clickToUploadInsuranceCertificate =
      'Click to upload insurance certificate';
  static const insuranceProvider = 'Insurance Provider ';
  static const policyNumber = 'Policy Number';
  static const coverageAmount = 'Coverage Amount';
  static const expirationDate2 = 'Expiration Date';
  static const suretyBond = 'Surety Bond';
  static const clickToUploadBondCertificate =
      'Click to upload bond certificate';
  static const bondProvider = 'Bond Provider';
  static const bondAmount = 'Bond Amount';
  static const required = 'Required';

  static const uploadImage = 'Upload image';
  static const uploadedImage = 'Uploaded Images';

  static const requirement = 'Requirements';

  static const recommended = 'Recommended';
  static const photos = 'Photos';

  static const licenseDocument = 'License Document ';
  static const optional = 'Optional';
  static const bondCertificate = 'Bond Certificate';
  static const bankName = 'Bank Name';
  static const accountHolderName = 'Account Holder Name';
  static const accountNumber = 'Account Number';
  static const routingNumber = 'Routing Number';
  static const fanaca = 'Fanaca';
  static const selectFanaca = 'Select fanaca ';
  static const viewDetails = 'View Details';

  static const messageCustomer = 'Message Customer';
  static const chooseCategory = 'Choose Category';
  static const budgetRange = 'Budget Range';

  static const filter = 'Filters';
  static const plumbing = 'Plumbing';
  static const electrical = 'Electrical';
  static const painting = 'Painting';
  static const landscaping = 'Landscaping';
  static const carpentry = 'Carpentry';
  static const cleaning = 'Cleaning';
  static const zeroToHundred = '\$0 - \$100';
  static const hundredToFiveHun = '\$100 - \$500';
  static const fiveHunToOneThousand = '\$500 - \$1000';
  static const onethousand = '\$1000';
  static const anytime = 'Anytime';
  static const Today = 'Today';
  static const thisWeek = 'This Week';
  static const thisMonth = 'This Month';
  static const describeYourTask = 'Describe your task';
  static const proDetails = 'Pros Detail';

  static const cancel = 'Cancel';
  static const back = 'Back';
  static const selectTasker = 'Select a Tasker';

  static const yourJobSuccess = 'Your job has been posted \nsuccessfully!';

  static const postAnotherJob = 'Post Another Job';
  static const viewDashboard = 'View Dashboard';

  static const customerSignature = 'Customer Signature';
  static const professionalSignature = 'Professional Signature';
  static const paymentStructure = 'Payment Structure';
  static const totalAmount = 'Total Project Amount:';
  static const description = 'Description';
  static const starDate = 'Start Date';
  static const date = 'Date';
  static const selectTime = 'Select time';

  static const signatureDescription =
      'By signing below, both parties acknowledge that they have read, understood, and agree to be bound by the terms and conditions of this agreement.';

  static const uploadIMag = 'Start Date';

  static const completionDate = 'Expected Completion Date';
  static const serviceProviderAgrees =
      'The service provider agrees to complete the work within the specified timeline. Any delays must be communicated and agreed upon by both parties.';

  static const projectTimeLine = '2. Project Timeline';

  static const submitBid = 'Submit Bid';
  static const portffolio = 'Portfolio';
  static const bookServices = 'Book a Service';
  static const service = 'Service';
  static const serviceFee = 'Service fee';
  static const total = 'Total';

  static const selectService = 'Select Service';

  static const email = 'Email address';
  static const enterEmailAddress = 'Enter email address';
  static const subject = 'Subject';
  static const enterSubject = 'Enter subject';
  static const enterLocation = 'Enter address or city';

  static const jobDetailDescription =
      'Describe the work you need done in detail...';

  static const message = 'Message';
  static const enterMessage = 'Enter message';

  static const bidNow = 'Bid Now';
  static const viewQuote = 'View Quotes';
  static const save = 'Save';
  static const jobTitle = 'Job Title *';
  static const categoryTag = 'Category *';
  static const subCategoryTag = 'Subcategory *';
  static const startDate = 'Start date';
  static const endDate = 'End date';

  static const postDayAgo = 'posted 2 days ago';

  static const viewJob = 'View Job';
  static const streetAddress = 'Street Address';
  static const optionalUnit = 'Optional unit or apt #';

  static const signAgreement = 'Sign Agreement';
  static const drawYourSignatrue = 'Draw Your Signature';
  static const agreementConfirmation = 'Agreement Confirmation';

  static const scopeOfWork = '1. Scope of work';
  static const projectTitle = 'Project Title';

  static const secureBankConnection = 'Secure Bank Connection via Stripe';
  static const yourBankingInfo =
      'Your banking information is encrypted and securely stored by Stripe. Capture Pro never stores your full account details.';
  static const paymentSetup = 'Payment Setup';
  static const paymentInformation = 'Payment Information';
  static const addYourBank =
      'Add your bank account to receive payments from completed jobs';
  static const finalStep = 'Final Step';
  static const reviewAndSubmit = 'Review & Submit';
  static const pleaseReviewYourInfo =
      'Please review your information and agree to our terms';
  static const edit = 'Edit';
  static const editProfile = 'Edit Profile';

  static const iAgreeToTerms =
      'I agree to the Terms of Service and\nPrivacy Policy';
  static const consentToBackground = 'I consent to a background check';
  static const byClickThisBox =
      'By checking this box, you agree to our platform\nterms, contractor agreement, and payment\nprocessing terms.';
  static const consentDescription =
      'Capture Pro conducts background checks on\nall professionals to ensure customer safety.\nThis helps build trust and credibility.\nbackground checks';
  static const whatNext = 'What happens next?';
  static const nextStepInfo =
      " Our verification team will review\nyour application and documents within 48 hours.\nOnce approved, you'll receive login credentials and\ncan start bidding on jobs immediately!";
  static const iAcceptThe = 'I accept the ';
  static const didntSignup = "Didn't receive OTP? ";
  static const iAgreeToReceive = ' I agree to receive email alerts and updates';
  static const termsAndConditions = 'Terms and Conditions';
  static const whatDoYouNeedHelp = "What do you need help with?";
  static const availableJob = 'Available Jobs';
  static const seeAll = 'See All';
  static const viewAll = 'View All';
  static const activeJobs = 'Active Jobs';
  static const ongoingProject = 'Track your ongoing projects';

  static const matchYourExpert =
      'Browse and bid on jobs matching your expertise';

  static const payementTransection = 'Payments & Transactions';
  static const askQuestion = 'Frequently Asked Questions';
  static const changePassword = 'Change password';
  static const contactUs = 'Contact Us';
  static const community = 'Community';
  static const askAboutThis = 'Ask About This';
  static const noProjectFound = 'No projects found';
  static const noSpotLight = 'No spotlight found';

  static const topAnswer = 'Top Answer';
  static const viewAllAnswers = 'View All Answers';
  static const recentWork = 'Recent Work';
  static const featuredProfessional = '🏆 Featured Professional';
  static const contactPro = 'Contact Pro';
  static const viewProfile = 'View profile';
  static const notification = 'Notifications';
  static const profileManagement = 'Profile Management';
  static const coreTrustBadges = ' Core Trust Badges';
  static const professionalCredibilityBadges =
      ' Professional Credibility Badges';
  static const specialQualificationBadges = 'Special Qualification Badges';
  static const customerReliabilityBadges = 'Customer Reliability Badges';

  static const badges = 'Badges';
  static const Subscription = 'Subscription';
  static const ChooseaPlan = 'Choose a Plan';
  static const communityDetail = 'Community Detail';

  static const SubscriptionText =
      'Post jobs, connect with contractors, and \nmanage payments easily.';
  static const monitorYourStatus = 'Monitor Your Earnings And Payment Status';
  static const fAQTitle =
      'If you have questions about how the platform works, browse through our FAQs below for quick answers.';

  static const paymentAndTracking = 'Payments & Tracking';
  static const frequentlyAskQuestion = 'Frequently Asked Questions';

  static const agreement = 'Agreements';
  static const agreementContract = 'Agreements & Contracts';
  static const homeownerpost = 'How does a homeowner post a job?';
  static const contractorMatch =
      'How are contractors \nmatched with homeowners?';
  static const chatContract = 'Can homeowners chat with \ncontractors?';
  static const paymentSupport = 'Is payment supported through the \nplatform?';
  static const contractorReceive = 'How do contractors receive payments?';
  static const postJob = 'Is there any fee to post a job?';
  static const post = 'Post';

  static const paymentHistory = 'Payment History';
  static const transactionHistory = 'Transaction History';
  static const allAgreement = 'All Agreement';
  static const manageCards = 'Manage Cards';
  static const plateformAbout = 'What is this platform about?';
  static const plateformDescription =
      'This platform helps homeowners post jobs and get matched with suitable contractors based on their skills, interests, and availability.';

  static const privacyPolicy = 'Privacy Policy';
  static const logouts = 'Logout';
  static const placeBid = 'Place a Bid';

  static const postNewJob = 'Post a new Job';
  static const letsStartBasic = "Let's start with the basics";
  static const tellUsWhatjob = "Tell us what job you need to get done.";

  static const applyFilter = 'Apply Filter';
  static const jobDetail = 'Job details';
  static const reviewSubmit = 'Review & Submit';
  static const taskLocation = 'What is the task location ?';
  static const howManyRoomClean = 'How many rooms would you like cleaned ?';
  static const bathroomNext = 'We’ll ask about bathrooms next.';
  static const submitJob =
      'Please review all details before submitting your job.';

  static const jobInfo = 'Provide more information about your job.';
  static const jobDetails = 'Job Details';
  static const fullPartialBathroom = 'Include full and partial bathrooms.';
  static const reviewYourJob = 'Review your job posting';

  static const bathroomClean = 'How many bathrooms would you like cleaned?';
  static const jobDescription = 'Job Description';
  static const allBid = 'All Bids';
  static const quotesReceived = '5 Quotes Received';

  static const responded = 'Responded';
  static const estimateTIme = 'Estimated Time';

  static const completedJob = 'Completed Jobs';

  static const someOneto = 'I need someone to:';
  static const describeSpace = 'What best describes your space ?';
  static const judgementHere = 'No judgements here.';
  static const petLive = 'Do any pets live  in your space?';
  static const petDescription =
      'This helps your Tasker bring the right tools for the job.';

  static const inspect =
      '- Inspect the sink and identify the source of the leak \n\n- Fix or replace any damaged parts \n\n- Ensure there are no future leaks \n\n- Clean up any water damage if necessary';

  static const doubleBasic =
      "The sink is a standard double-basin stainless steel sink with a garbage disposal. I'm available most days after 3 PM and on weekends. \n\nPlease let me know your availability and estimated cost for the repair.";

  static const kitchenSink =
      'I have a kitchen sink that has been leaking for the past week. The leak appears to be coming from under the sink, possibly from the pipes or the garbage disposal connection.';

  static const agreementDetail = 'Agreements Details';

  static const enterBidAmount = 'Enter your bid amount';
  static const enterProposal = 'Enter your proposal';
  static const suggestedBudget = 'Suggested Budget:';
  static const budget = 'Budget';
  static const about = 'About';
  static const quoteRecieve = '5 Quotes Received';
  static const aboutDescriptionPros =
      "Welcome! I'm Alicia and I've been providing professional cleaning services for over 8 years. My goal is to make your home sparkle while giving you more time to focus on what matters most. I take pride in my attention to detail and use only eco-friendly cleaning products that are safe for your family and pets.";

  static const withAWeek = 'With A Week';
  static const cleaningServices = 'Professional cleaning service';

  static const flexible = 'Flexible';
  static const price = 'Price';
  static const available = 'Available:';

  static const yearExperience = 'Years \nExperience';
  static const happyClient = 'Happy \nClients';
  static const satisfactionRate = 'Satisfaction \nRate';
  static const jobtitle = 'Job Title';

  static const serviceOffer = 'Services Offered';
  static const basicInfomation = 'Basic Information';
  static const basicInfo = 'Basic Info';
  static const newJobDescription =
      "The Electrical & Plumbing Technician is responsible for installing, maintaining, repairing, and troubleshooting electrical systems and plumbing networks across residential, commercial, or industrial sites. The role requires strong technical knowledge, attention to detail, and adherence to safety standards.";

  static const sortedBy = 'Sorted By: Recommended';
  static const sortedby = 'Sorted by:';
  static const projectType = 'ProjectType:';

  static const minimunRequired = '2 hour minimum required';
  static const taskOverall = '40 Cleaning taks overall';

  static const timeLine = 'Timeline';
  static const time = 'Time';

  static const posted = 'Posted';
  static const reviews = 'Reviews';
  static const accepted = 'Accepted';
  static const rejected = 'Rejected';

  static const currentBid = 'Current Bids';
  static const bidsReceive = 'Bids Received';

  static const acceptBids = 'Accepting Bids';
  static const acceptQuotes = 'Accept Quotes';

  static const dashboardText =
      "We'll notify you when professionals start showing interest in your job. You can manage your posting from your dashboard.";

  static const projectRequirement =
      'Enter a competitive bid based on the project requirements';
  static const proposalIncrease =
      'A detailed proposal increases your chances of winning the job';
  static const previewAgreement = 'Preview Agreement';
  static const digitalSignature = 'Digital Signature';
  static const reviewAgreement =
      'Review the agreement details and provide your digital signature';

  static const professionalServices = 'Professional (Service Provider)';
  static const customer = 'Customer (Client)';
  static const PartiesAgreement = 'Parties to the Agreement';
  static const agreementTerms = 'I have read and understood all ';
  static const ofThisAgreement = ' of this agreement';
  static const paymentTerm =
      'I agree to the payment terms and project timeline as outlined';
  static const legalTerms =
      'I understand that this digital signature is legally binding';

  static const paymentMilestone = 'Payment Milestone';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';
  // static const next = 'Next';

  static const verifiedProfile = 'Verified\n Profile';

  static const licensedContractor = 'Licensed \nContractor';
  static const insured = 'Insured';
  static const Bonded = 'Bonded';
  static const BackgroundChecked = 'Background \nChecked';

  static const checkboxValidation = 'Dummy Checkbox Validation Message';

  static final List<OnboardingModel> onboardingList = [
    OnboardingModel(
      title: 'Post Your Job Easily',
      subtitle:
          'Post any home repair or improvement\njob in minutes.\n\nDescribe what you need, set your budget,\nand let the right contractors find you.',
      img: AppAssets.imagesOnboard1,
    ),
    OnboardingModel(
      title: 'Chat & Finalize Details',
      subtitle:
          'Chat directly with contractors to discuss\nrequirements, compare offers, and finalize\nyour agreement—all within the app.',
      img: AppAssets.imagesOnboard2,
    ),
    OnboardingModel(
      title: 'Secure Payments',
      subtitle:
          'Make safe, quick payments for small jobs\nright through the platform.\n\nYour transactions are protected and\ntransparent.',
      img: AppAssets.imagesOnboard3,
    ),
    OnboardingModel(
      title: 'Trusted Professionals',
      subtitle:
          'All contractors are verified and reviewed,\nso you can hire with confidence and peace\nof mind.',
      img: AppAssets.imagesOnboard4,
    ),
  ];
}
