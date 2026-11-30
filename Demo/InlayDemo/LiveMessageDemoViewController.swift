//
//  LiveMessageDemoViewController.swift
//  InlayDemo
//
//  Created by Codex on 2026/5/14.
//

import UIKit

final class LiveMessageDemoViewController: UIViewController {

    private let textFont = UIFont.systemFont(ofSize: 14.0)
    private let singleLineLabel = InlayLabel()
    private let singleLineOverflowLabel = InlayLabel()
    private let textView = InlayTextView()
    private let tableView = UITableView(frame: .zero, style: .plain)
    private var messages = [(tags: [DemoTag], text: String)]()

    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        self.view.backgroundColor = UIColor(red: 0.07, green: 0.08, blue: 0.10, alpha: 1.0)
        self.configureSingleLineExample()
        self.configureTextView()
        self.configureMessageList()
        self.reloadMessages()
    }

    private func configureSingleLineExample() {
        let caption = self.makeCaption("单行 · 自定义视图在后面")
        let container = self.makeCard()
        let trailingTags = [
            DemoTag(text: "置顶", backgroundColor: UIColor(red: 0.90, green: 0.22, blue: 0.27, alpha: 1.0)),
            DemoTag(text: "公告", backgroundColor: UIColor(red: 0.30, green: 0.30, blue: 0.34, alpha: 1.0))
        ]

        self.configureSingleLineLabel(self.singleLineLabel)
        self.singleLineLabel.attributedText = self.makeMessageText(
            "欢迎来到直播间",
            tags: trailingTags,
            trailingSymbol: "megaphone.fill",
            tagsAfterText: true
        )

        self.configureSingleLineLabel(self.singleLineOverflowLabel)
        self.singleLineOverflowLabel.attributedText = self.makeMessageText(
            "这条公告固定一行，自定义视图跟在文字后面。超出宽度时，末尾的标签会和文字一起被截断。",
            tags: trailingTags,
            trailingSymbol: "megaphone.fill",
            tagsAfterText: true
        )

        container.addSubview(self.singleLineLabel)
        container.addSubview(self.singleLineOverflowLabel)
        self.view.addSubview(caption)
        self.view.addSubview(container)

        NSLayoutConstraint.activate([
            caption.topAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.topAnchor, constant: 16.0),
            caption.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor, constant: 16.0),
            caption.trailingAnchor.constraint(lessThanOrEqualTo: self.view.safeAreaLayoutGuide.trailingAnchor, constant: -16.0),

            container.topAnchor.constraint(equalTo: caption.bottomAnchor, constant: 8.0),
            container.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor, constant: 16.0),
            container.trailingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.trailingAnchor, constant: -16.0),

            self.singleLineLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 12.0),
            self.singleLineLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -12.0),
            self.singleLineLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 10.0),

            self.singleLineOverflowLabel.leadingAnchor.constraint(equalTo: self.singleLineLabel.leadingAnchor),
            self.singleLineOverflowLabel.trailingAnchor.constraint(equalTo: self.singleLineLabel.trailingAnchor),
            self.singleLineOverflowLabel.topAnchor.constraint(equalTo: self.singleLineLabel.bottomAnchor, constant: 8.0),
            self.singleLineOverflowLabel.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -10.0)
        ])
    }

    private func configureSingleLineLabel(_ label: InlayLabel) {
        label.numberOfLines = 1
        label.lineBreakMode = .byTruncatingTail
        label.font = self.textFont
        label.textColor = UIColor(white: 0.95, alpha: 1.0)
        label.setContentHuggingPriority(.required, for: .vertical)
        label.setContentCompressionResistancePriority(.required, for: .vertical)
        label.translatesAutoresizingMaskIntoConstraints = false
    }

    private func configureTextView() {
        let caption = self.makeCaption("多行 · InlayTextView")
        guard let singleLineCard = self.singleLineOverflowLabel.superview else {
            return
        }

        self.textView.backgroundColor = UIColor(white: 1.0, alpha: 0.06)
        self.textView.layer.cornerRadius = 8.0
        self.textView.clipsToBounds = true
        self.textView.isEditable = false
        self.textView.isSelectable = false
        self.textView.alwaysBounceVertical = true
        self.textView.showsVerticalScrollIndicator = false
        self.textView.contentInsetAdjustmentBehavior = .never
        self.textView.textContainerInset = UIEdgeInsets(top: 10.0, left: 12.0, bottom: 10.0, right: 12.0)
        self.textView.textContainer.lineFragmentPadding = 0.0
        self.textView.translatesAutoresizingMaskIntoConstraints = false

        self.view.addSubview(caption)
        self.view.addSubview(self.textView)

        NSLayoutConstraint.activate([
            caption.topAnchor.constraint(equalTo: singleLineCard.bottomAnchor, constant: 20.0),
            caption.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor, constant: 16.0),
            caption.trailingAnchor.constraint(lessThanOrEqualTo: self.view.safeAreaLayoutGuide.trailingAnchor, constant: -16.0),

            self.textView.topAnchor.constraint(equalTo: caption.bottomAnchor, constant: 8.0),
            self.textView.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor, constant: 16.0),
            self.textView.trailingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.trailingAnchor, constant: -16.0),
            self.textView.heightAnchor.constraint(equalToConstant: 132.0)
        ])
    }

    private func configureMessageList() {
        let caption = self.makeCaption("多行列表 · InlayLabel")

        self.tableView.backgroundColor = .clear
        self.tableView.separatorStyle = .none
        self.tableView.alwaysBounceVertical = true
        self.tableView.showsVerticalScrollIndicator = false
        self.tableView.rowHeight = UITableView.automaticDimension
        self.tableView.estimatedRowHeight = 32.0
        self.tableView.contentInsetAdjustmentBehavior = .never
        self.tableView.contentInset = UIEdgeInsets(top: 4.0, left: 0.0, bottom: 16.0, right: 0.0)
        self.tableView.dataSource = self
        self.tableView.delegate = self
        self.tableView.register(MessageCell.self, forCellReuseIdentifier: MessageCell.reuseIdentifier)
        self.tableView.translatesAutoresizingMaskIntoConstraints = false

        self.view.addSubview(caption)
        self.view.addSubview(self.tableView)

        NSLayoutConstraint.activate([
            caption.topAnchor.constraint(equalTo: self.textView.bottomAnchor, constant: 20.0),
            caption.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor, constant: 16.0),
            caption.trailingAnchor.constraint(lessThanOrEqualTo: self.view.safeAreaLayoutGuide.trailingAnchor, constant: -16.0),

            self.tableView.topAnchor.constraint(equalTo: caption.bottomAnchor, constant: 8.0),
            self.tableView.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor),
            self.tableView.trailingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.trailingAnchor),
            self.tableView.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }

    private func reloadMessages() {
        self.messages = [
            ([.init(text: "房管", backgroundColor: UIColor(red: 0.16, green: 0.48, blue: 0.92, alpha: 1.0)),
              .init(text: "Lv.18", backgroundColor: UIColor(red: 0.92, green: 0.43, blue: 0.18, alpha: 1.0))],
             "阿澈：这一波操作太细了，主播直接拉满。"),
            ([.init(text: "主播", backgroundColor: UIColor(red: 0.86, green: 0.22, blue: 0.35, alpha: 1.0))],
             "欢迎新进直播间的朋友，点点关注不迷路。"),
            ([.init(text: "贵宾", backgroundColor: UIColor(red: 0.50, green: 0.30, blue: 0.88, alpha: 1.0)),
              .init(text: "守护", backgroundColor: UIColor(red: 0.14, green: 0.62, blue: 0.53, alpha: 1.0))],
             "墨白：这个 InlayLabel 支持多标签和长文本自动换行，用在公屏消息里正合适。"),
            ([.init(text: "新人", backgroundColor: UIColor(red: 0.19, green: 0.58, blue: 0.36, alpha: 1.0))],
             "青柠：刚进来，发生什么了？"),
            ([.init(text: "粉丝团", backgroundColor: UIColor(red: 0.84, green: 0.33, blue: 0.70, alpha: 1.0)),
              .init(text: "Lv.6", backgroundColor: UIColor(red: 0.25, green: 0.49, blue: 0.91, alpha: 1.0))],
             "小北：这把节奏好快，字幕和标签混排看起来也很稳。"),
            ([.init(text: "管理员", backgroundColor: UIColor(red: 0.13, green: 0.44, blue: 0.78, alpha: 1.0))],
             "请大家文明发言，不要刷屏。"),
            ([.init(text: "SVIP", backgroundColor: UIColor(red: 0.93, green: 0.59, blue: 0.16, alpha: 1.0)),
              .init(text: "榜一", backgroundColor: UIColor(red: 0.90, green: 0.22, blue: 0.27, alpha: 1.0))],
             "山海：主播这个连招我学会了，等我去训练场试一下。"),
            ([.init(text: "房管", backgroundColor: UIColor(red: 0.16, green: 0.48, blue: 0.92, alpha: 1.0))],
             "阿澈：后面的朋友看这里，当前演示的是 UIView 作为附件插入文本。"),
            ([.init(text: "贵宾", backgroundColor: UIColor(red: 0.50, green: 0.30, blue: 0.88, alpha: 1.0))],
             "云舟：长消息也可以继续换行，比如这一条会占两行，主要用来观察标签在多行文本第一行里的位置是否稳定。"),
            ([.init(text: "主播", backgroundColor: UIColor(red: 0.86, green: 0.22, blue: 0.35, alpha: 1.0)),
              .init(text: "公告", backgroundColor: UIColor(red: 0.30, green: 0.30, blue: 0.34, alpha: 1.0))],
             "下一局马上开始，大家可以继续在公屏里发问题。"),
            ([.init(text: "Lv.22", backgroundColor: UIColor(red: 0.92, green: 0.43, blue: 0.18, alpha: 1.0))],
             "无声：这个列表滚动起来以后，复用同一类 InlayLabel 就够了。"),
            ([.init(text: "守护", backgroundColor: UIColor(red: 0.14, green: 0.62, blue: 0.53, alpha: 1.0)),
              .init(text: "连麦", backgroundColor: UIColor(red: 0.41, green: 0.35, blue: 0.86, alpha: 1.0))],
             "南星：我这边看标签宽度和文字都正常，滚动时也不会跳。"),
            ([.init(text: "新人", backgroundColor: UIColor(red: 0.19, green: 0.58, blue: 0.36, alpha: 1.0)),
              .init(text: "首评", backgroundColor: UIColor(red: 0.80, green: 0.39, blue: 0.20, alpha: 1.0))],
             "一颗糖：第一次发言，测试一下短文本。"),
            ([.init(text: "粉丝团", backgroundColor: UIColor(red: 0.84, green: 0.33, blue: 0.70, alpha: 1.0))],
             "鹿鸣：列表不用设置 preferredMaxLayoutWidth，多行高度也会跟着文字走。")
        ]

        let transcript = NSMutableAttributedString()
        for (index, message) in self.messages.enumerated() {
            if index > 0 {
                transcript.append(NSAttributedString(string: "\n", attributes: [.font: self.textFont]))
            }
            transcript.append(self.makeMessageText(message.text, tags: message.tags, trailingSymbol: "basketball.fill"))
        }
        self.textView.attributedText = transcript
        self.tableView.reloadData()
    }

    private func makeMessageText(_ text: String,
                                 tags: [DemoTag],
                                 leadingSymbol: String? = nil,
                                 trailingSymbol: String? = nil,
                                 tagsAfterText: Bool = false) -> NSAttributedString {
        let result = NSMutableAttributedString()
        let spacer = NSAttributedString(string: " ", attributes: [.font: self.textFont])
        let textContent = NSAttributedString(string: text,
                                             attributes: [
                                                 .font: self.textFont,
                                                 .foregroundColor: UIColor(white: 0.95, alpha: 1.0)
                                             ])

        if let leadingSymbol = leadingSymbol {
            result.append(self.symbolAttachment(leadingSymbol, tint: UIColor(red: 0.98, green: 0.76, blue: 0.28, alpha: 1.0)))
            result.append(spacer)
        }

        if tagsAfterText {
            result.append(textContent)
        }

        for tag in tags {
            if result.length > 0 {
                result.append(spacer)
            }
            result.append(self.viewAttachment(DemoTagView(tag: tag)))
        }

        if tagsAfterText == false {
            if result.length > 0 {
                result.append(spacer)
            }
            result.append(textContent)
        }

        if let trailingSymbol = trailingSymbol {
            result.append(spacer)
            result.append(self.symbolAttachment(trailingSymbol, tint: UIColor(red: 0.98, green: 0.55, blue: 0.22, alpha: 1.0)))
        }

        return result
    }

    private func symbolAttachment(_ systemName: String, tint: UIColor) -> NSAttributedString {
        let configuration = UIImage.SymbolConfiguration(pointSize: self.textFont.pointSize, weight: .semibold)
        let imageView = UIImageView(image: UIImage(systemName: systemName, withConfiguration: configuration))
        imageView.tintColor = tint
        return self.viewAttachment(imageView)
    }

    private func viewAttachment(_ view: UIView) -> NSAttributedString {
        let size = self.attachmentSize(for: view)
        let yOffset = ((self.textFont.capHeight - size.height) / 2.0).rounded()
        let bounds = CGRect(x: 0.0, y: yOffset, width: size.width, height: size.height)
        return NSAttributedString(attachment: InlayTextAttachment(view: view, bounds: bounds))
    }

    private func attachmentSize(for view: UIView) -> CGSize {
        let intrinsic = view.intrinsicContentSize
        if intrinsic.width > 0.0, intrinsic.height > 0.0,
           intrinsic.width != UIView.noIntrinsicMetric, intrinsic.height != UIView.noIntrinsicMetric {
            return CGSize(width: ceil(intrinsic.width), height: ceil(intrinsic.height))
        }

        view.sizeToFit()
        return CGSize(width: ceil(view.bounds.width), height: ceil(view.bounds.height))
    }

    private func makeCaption(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .systemFont(ofSize: 12.0, weight: .medium)
        label.textColor = UIColor(white: 1.0, alpha: 0.45)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }

    private func makeCard() -> UIView {
        let view = UIView()
        view.backgroundColor = UIColor(white: 1.0, alpha: 0.06)
        view.layer.cornerRadius = 8.0
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }

}

extension LiveMessageDemoViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.messages.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MessageCell.reuseIdentifier, for: indexPath) as! MessageCell
        let message = self.messages[indexPath.row]
        cell.configure(attributedText: self.makeMessageText(message.text, tags: message.tags))
        return cell
    }

}

private final class MessageCell: UITableViewCell {

    static let reuseIdentifier = "MessageCell"

    private let messageLabel = InlayLabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        self.commonInit()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        self.commonInit()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        self.messageLabel.attributedText = nil
    }

    func configure(attributedText: NSAttributedString) {
        self.messageLabel.attributedText = attributedText
    }

    private func commonInit() {
        self.backgroundColor = .clear
        self.contentView.backgroundColor = .clear
        self.selectionStyle = .none

        self.messageLabel.numberOfLines = 0
        self.messageLabel.font = .systemFont(ofSize: 14.0)
        self.messageLabel.textColor = .white
        self.messageLabel.setContentCompressionResistancePriority(.required, for: .vertical)
        self.messageLabel.setContentHuggingPriority(.required, for: .vertical)
        self.messageLabel.translatesAutoresizingMaskIntoConstraints = false

        self.contentView.addSubview(self.messageLabel)

        NSLayoutConstraint.activate([
            self.messageLabel.leadingAnchor.constraint(equalTo: self.contentView.leadingAnchor, constant: 16.0),
            self.messageLabel.trailingAnchor.constraint(lessThanOrEqualTo: self.contentView.trailingAnchor, constant: -16.0),
            self.messageLabel.topAnchor.constraint(equalTo: self.contentView.topAnchor, constant: 4.0),
            self.messageLabel.bottomAnchor.constraint(equalTo: self.contentView.bottomAnchor, constant: -4.0)
        ])
    }

}

private struct DemoTag {
    var text: String
    var textColor: UIColor = .white
    var backgroundColor: UIColor
}

private final class DemoTagView: UILabel {

    private let contentInsets = UIEdgeInsets(top: 2.0, left: 5.0, bottom: 2.0, right: 5.0)

    init(tag: DemoTag) {
        super.init(frame: .zero)
        self.text = tag.text
        self.font = .systemFont(ofSize: 11.0, weight: .semibold)
        self.textColor = tag.textColor
        self.backgroundColor = tag.backgroundColor
        self.lineBreakMode = .byClipping
        self.layer.cornerRadius = 3.0
        self.layer.masksToBounds = true
    }

    required init?(coder: NSCoder) {
        fatalError("DemoTagView cannot be decoded.")
    }

    override var intrinsicContentSize: CGSize {
        let size = super.intrinsicContentSize
        return CGSize(width: size.width + self.contentInsets.left + self.contentInsets.right,
                      height: size.height + self.contentInsets.top + self.contentInsets.bottom)
    }

    override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: self.contentInsets))
    }

}
