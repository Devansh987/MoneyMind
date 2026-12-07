import UIKit

var userName = "Student"
var balance = 10000
var totalSaved = 0
var xpPoints = 0
var challengesDone = 0

class WelcomeViewController: UIViewController {

    @IBOutlet weak var cardContainerView: UIView?
    @IBOutlet weak var titleLabel: UILabel?
    @IBOutlet weak var subtitleLabel: UILabel?
    @IBOutlet weak var descriptionLabel: UILabel?
    @IBOutlet weak var getStartedButton: UIButton?

    override func viewDidLoad() {
        super.viewDidLoad()
        cardContainerView?.layer.cornerRadius = 12
    }

    @IBAction func getStartedTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "showLoginSegue", sender: self)
    }
}

class LoginViewController: UIViewController {

    @IBOutlet weak var cardContainerView: UIView?
    @IBOutlet weak var headerTitleLabel: UILabel?
    @IBOutlet weak var headerSubtitleLabel: UILabel?
    @IBOutlet weak var usernameTextField: UITextField?
    @IBOutlet weak var passwordTextField: UITextField?
    @IBOutlet weak var loginButton: UIButton?
    @IBOutlet weak var demoLoginButton: UIButton?

    override func viewDidLoad() {
        super.viewDidLoad()
        cardContainerView?.layer.cornerRadius = 12
    }

    @IBAction func loginButtonTapped(_ sender: UIButton) {
        let name = usernameTextField?.text ?? ""
        let pass = passwordTextField?.text ?? ""

        if name.isEmpty || pass.isEmpty {
            let alert = UIAlertController(title: "Error", message: "Enter username and password", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        userName = name
        performSegue(withIdentifier: "loginToMainTabSegue", sender: self)
    }

    @IBAction func demoLoginButtonTapped(_ sender: UIButton) {
        userName = "Student"
        performSegue(withIdentifier: "loginToMainTabSegue", sender: self)
    }
}

class MainTabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
    }
}

class DashboardViewController: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView?
    @IBOutlet weak var welcomeLabel: UILabel?
    @IBOutlet weak var balanceCardView: UIView?
    @IBOutlet weak var balanceAmountLabel: UILabel?
    @IBOutlet weak var savingsAmountLabel: UILabel?
    @IBOutlet weak var gamificationCardView: UIView?
    @IBOutlet weak var levelBadgeLabel: UILabel?
    @IBOutlet weak var xpPointsLabel: UILabel?
    @IBOutlet weak var xpProgressView: UIProgressView?
    @IBOutlet weak var xpProgressDescriptionLabel: UILabel?
    @IBOutlet weak var challengeCardView: UIView?
    @IBOutlet weak var dailyChallengeTitleLabel: UILabel?
    @IBOutlet weak var dailyChallengeDescLabel: UILabel?
    @IBOutlet weak var startChallengeButton: UIButton?
    @IBOutlet weak var budgetPlannerButton: UIButton?
    @IBOutlet weak var savingsGoalsButton: UIButton?
    @IBOutlet weak var challengesButton: UIButton?

    override func viewDidLoad() {
        super.viewDidLoad()
        balanceCardView?.layer.cornerRadius = 12
        gamificationCardView?.layer.cornerRadius = 12
        challengeCardView?.layer.cornerRadius = 12
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        welcomeLabel?.text = "Welcome, \(userName)!"
        balanceAmountLabel?.text = "₹\(balance)"
        savingsAmountLabel?.text = "Total Saved: ₹\(totalSaved)"
        xpPointsLabel?.text = "\(xpPoints) XP"
        xpProgressView?.progress = Float(xpPoints) / 100.0

        if xpPoints >= 100 {
            levelBadgeLabel?.text = "Level 2: Smart Saver"
            xpProgressDescriptionLabel?.text = "Great job!"
        } else {
            levelBadgeLabel?.text = "Level 1: Novice Saver"
            xpProgressDescriptionLabel?.text = "\(100 - xpPoints) XP to Next Level"
        }
    }

    @IBAction func startChallengeTapped(_ sender: UIButton) {
        tabBarController?.selectedIndex = 3
    }

    @IBAction func budgetPlannerTapped(_ sender: UIButton) {
        tabBarController?.selectedIndex = 1
    }

    @IBAction func savingsGoalsTapped(_ sender: UIButton) {
        tabBarController?.selectedIndex = 2
    }

    @IBAction func challengesTapped(_ sender: UIButton) {
        tabBarController?.selectedIndex = 3
    }
}

class BudgetViewController: UIViewController, UITableViewDataSource {

    @IBOutlet weak var incomeCardView: UIView?
    @IBOutlet weak var incomeTextField: UITextField?
    @IBOutlet weak var setIncomeButton: UIButton?
    @IBOutlet weak var remainingBalanceLabel: UILabel?
    @IBOutlet weak var addExpenseCardView: UIView?
    @IBOutlet weak var expenseTitleTextField: UITextField?
    @IBOutlet weak var expenseAmountTextField: UITextField?
    @IBOutlet weak var categorySegmentedControl: UISegmentedControl?
    @IBOutlet weak var budgetAllocationSlider: UISlider?
    @IBOutlet weak var allocationPercentLabel: UILabel?
    @IBOutlet weak var addExpenseButton: UIButton?
    @IBOutlet weak var expensesTableView: UITableView?

    var expenses = ["Textbooks - ₹1200", "Bus Pass - ₹800", "Cafeteria - ₹450"]

    override func viewDidLoad() {
        super.viewDidLoad()
        incomeCardView?.layer.cornerRadius = 12
        addExpenseCardView?.layer.cornerRadius = 12
        expensesTableView?.dataSource = self
        remainingBalanceLabel?.text = "Remaining Balance: ₹\(balance)"
    }

    @IBAction func setIncomeTapped(_ sender: UIButton) {
        if let amount = Int(incomeTextField?.text ?? "") {
            balance = amount
            remainingBalanceLabel?.text = "Remaining Balance: ₹\(balance)"
        }
    }

    @IBAction func sliderValueChanged(_ sender: UISlider) {
        allocationPercentLabel?.text = "Spending Limit: \(Int(sender.value))%"
    }

    @IBAction func addExpenseTapped(_ sender: UIButton) {
        let title = expenseTitleTextField?.text ?? ""
        let amount = Int(expenseAmountTextField?.text ?? "") ?? 0
        if title.isEmpty || amount <= 0 { return }

        balance -= amount
        expenses.insert("\(title) - ₹\(amount)", at: 0)
        remainingBalanceLabel?.text = "Remaining Balance: ₹\(balance)"
        expensesTableView?.reloadData()

        expenseTitleTextField?.text = ""
        expenseAmountTextField?.text = ""
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return expenses.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExpenseCell", for: indexPath)
        cell.textLabel?.text = expenses[indexPath.row]
        cell.detailTextLabel?.text = "Expense"
        return cell
    }
}

class SavingsViewController: UIViewController, UITableViewDataSource {

    @IBOutlet weak var addGoalCardView: UIView?
    @IBOutlet weak var goalNameTextField: UITextField?
    @IBOutlet weak var targetAmountTextField: UITextField?
    @IBOutlet weak var initialSavedTextField: UITextField?
    @IBOutlet weak var targetAmountSlider: UISlider?
    @IBOutlet weak var sliderValueLabel: UILabel?
    @IBOutlet weak var createGoalButton: UIButton?
    @IBOutlet weak var goalsTableView: UITableView?

    var goals = ["Emergency Fund - ₹5000", "College Laptop - ₹4000"]

    override func viewDidLoad() {
        super.viewDidLoad()
        addGoalCardView?.layer.cornerRadius = 12
        goalsTableView?.dataSource = self
    }

    @IBAction func sliderChanged(_ sender: UISlider) {
        let val = Int(sender.value)
        targetAmountTextField?.text = "\(val)"
        sliderValueLabel?.text = "Quick Target: ₹\(val)"
    }

    @IBAction func createGoalTapped(_ sender: UIButton) {
        let name = goalNameTextField?.text ?? ""
        let saved = Int(initialSavedTextField?.text ?? "") ?? 0
        if name.isEmpty { return }

        totalSaved += saved
        goals.insert("\(name) - ₹\(saved)", at: 0)
        goalsTableView?.reloadData()

        goalNameTextField?.text = ""
        initialSavedTextField?.text = ""
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return goals.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SavingsGoalCell", for: indexPath)
        cell.textLabel?.text = goals[indexPath.row]
        cell.detailTextLabel?.text = "Savings Goal"
        return cell
    }
}

class ChallengesViewController: UIViewController {

    @IBOutlet weak var progressCardView: UIView?
    @IBOutlet weak var challengeNumberLabel: UILabel?
    @IBOutlet weak var xpBadgeLabel: UILabel?
    @IBOutlet weak var scenarioCardView: UIView?
    @IBOutlet weak var scenarioTextLabel: UILabel?
    @IBOutlet weak var option1Button: UIButton?
    @IBOutlet weak var option2Button: UIButton?
    @IBOutlet weak var option3Button: UIButton?
    @IBOutlet weak var resultCardView: UIView?
    @IBOutlet weak var resultTitleLabel: UILabel?
    @IBOutlet weak var resultExplanationLabel: UILabel?
    @IBOutlet weak var nextChallengeButton: UIButton?

    var index = 0
    let questions = [
        "You have ₹2,000 left. Want ₹1,500 headphones. What should you do?",
        "You got ₹5,000 extra. How should you use it?",
        "Your friends order takeout daily. What should you do?"
    ]
    let options = [
        ["Buy on credit", "Save up first", "Spend on party"],
        ["Save ₹3,000", "Buy shoes", "Spend all"],
        ["Order daily", "Cook at home", "Skip meals"]
    ]
    let correctAnswers = [1, 0, 1]

    override func viewDidLoad() {
        super.viewDidLoad()
        progressCardView?.layer.cornerRadius = 12
        scenarioCardView?.layer.cornerRadius = 12
        resultCardView?.layer.cornerRadius = 12
        loadQuestion()
    }

    func loadQuestion() {
        challengeNumberLabel?.text = "Challenge \(index + 1) of \(questions.count)"
        xpBadgeLabel?.text = "XP: \(xpPoints)"
        scenarioTextLabel?.text = questions[index]
        option1Button?.setTitle(options[index][0], for: .normal)
        option2Button?.setTitle(options[index][1], for: .normal)
        option3Button?.setTitle(options[index][2], for: .normal)
        resultCardView?.isHidden = true
    }

    @IBAction func optionTapped(_ sender: UIButton) {
        if sender.tag == correctAnswers[index] {
            xpPoints += 10
            challengesDone += 1
            resultTitleLabel?.text = "Correct! +10 XP"
            resultExplanationLabel?.text = "Good financial decision!"
        } else {
            resultTitleLabel?.text = "Wrong Choice"
            resultExplanationLabel?.text = "Try to save more next time."
        }
        xpBadgeLabel?.text = "XP: \(xpPoints)"
        resultCardView?.isHidden = false
    }

    @IBAction func nextChallengeTapped(_ sender: UIButton) {
        index = (index + 1) % questions.count
        loadQuestion()
    }
}

class ProfileViewController: UIViewController {

    @IBOutlet weak var profileCardView: UIView?
    @IBOutlet weak var usernameLabel: UILabel?
    @IBOutlet weak var emailLabel: UILabel?
    @IBOutlet weak var statsCardView: UIView?
    @IBOutlet weak var xpValueLabel: UILabel?
    @IBOutlet weak var levelValueLabel: UILabel?
    @IBOutlet weak var challengesCompletedLabel: UILabel?
    @IBOutlet weak var badgesCountLabel: UILabel?
    @IBOutlet weak var settingsCardView: UIView?
    @IBOutlet weak var notificationSwitch: UISwitch?
    @IBOutlet weak var notificationStatusLabel: UILabel?
    @IBOutlet weak var tipsCardView: UIView?
    @IBOutlet weak var financialTipTextView: UITextView?
    @IBOutlet weak var refreshTipButton: UIButton?
    @IBOutlet weak var viewBadgesButton: UIButton?
    @IBOutlet weak var resetProgressButton: UIButton?

    let tips = [
        "Save 20% of your pocket money.",
        "Track your daily expenses.",
        "Build an emergency fund."
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        profileCardView?.layer.cornerRadius = 12
        statsCardView?.layer.cornerRadius = 12
        settingsCardView?.layer.cornerRadius = 12
        tipsCardView?.layer.cornerRadius = 12
        financialTipTextView?.text = tips[0]
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        usernameLabel?.text = userName
        emailLabel?.text = "\(userName.lowercased())@college.edu"
        xpValueLabel?.text = "Current XP: \(xpPoints)"
        levelValueLabel?.text = "Level: \(xpPoints >= 100 ? 2 : 1)"
        challengesCompletedLabel?.text = "Challenges Done: \(challengesDone)"
        badgesCountLabel?.text = "Total Saved: ₹\(totalSaved)"
    }

    @IBAction func notificationSwitchChanged(_ sender: UISwitch) {
        notificationStatusLabel?.text = sender.isOn ? "Reminders: ON" : "Reminders: OFF"
    }

    @IBAction func refreshTipTapped(_ sender: UIButton) {
        financialTipTextView?.text = tips.randomElement()
    }

    @IBAction func viewBadgesTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: "Badges", message: "🐖 First Saver\n🧠 Smart Spender\n📊 Budget Master", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @IBAction func resetProgressTapped(_ sender: UIButton) {
        balance = 10000
        totalSaved = 0
        xpPoints = 0
        challengesDone = 0
        viewWillAppear(false)
    }
}
