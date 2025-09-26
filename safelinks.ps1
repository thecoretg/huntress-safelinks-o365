Connect-ExchangeOnline -UserPrincipalName username@domain_1.com

$domainsToApply = @(
    "domain_1.com",
    "domain_2.com"
)

$excludedUrls = @(
    "*.mycurricula.com/*",
    "*.alerts.mycurricula.com/*",
    "*.phish.mycurricula.com/*",
    "*.securitynotifications.org/*",
    "*.security-updater.com/*",
    "*.amazonsecurity.org/*",
    "*.breach-notice.com/*",
    "*.filesharingnow.com/*",
    "*.mailbox-quota.com/*",
    "*.passwordsnotification.com/*",
    "*.securelinkedin.com/*",
    "*.fraud-assistance.com/*",
    "*.payment-process.com/*",
    "*.news-article.com/*",
    "*.invite-meeting.com/*",
    "*.feedback-collect.com/*",
    "*.businessnotice.org/*",
    "*.databoxonline.com/*",
    "*.electronic-hr.com/*",
    "*.emailtransaction.com/*",
    "*.employee-services.org/*",
    "*.governmentnotice.org/*",
    "*.notificationservices.org/*"
)

New-SafeLinksPolicy -Name "Huntress URLs" `
    -DisableUrlRewrite $true `
    -DoNotRewriteUrls $excludedUrls `

New-SafeLinksRule -Name "Huntress Safelinks Bypass" `
    -SafeLinksPolicy "Huntress URLs" `
    -RecipientDomainIs $domainsToApply

