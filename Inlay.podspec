Pod::Spec.new do |s|
  s.name         = "Inlay"
  s.version      = "1.0.0"
  s.summary      = "Embed UIView subviews inline with text in UILabel or UITextView."
  s.homepage     = "https://github.com/sul/Inlay"
  s.license      = "MIT"
  s.author       = "sul"
  s.platform     = :ios, "11.0"
  s.source       = { :git => "https://github.com/sul/Inlay.git", :tag => s.version }
  s.requires_arc = true
  s.swift_version = "5.0"
  s.source_files = "Sources/*.{swift}"
  s.resource_bundles = { 'Inlay' => ['Sources/PrivacyInfo.xcprivacy'] }
end
