class_name SocialResource
enum Type {
	Jokes,  # Puns?
	SobStories,
	Passwords,
	Rizz,
	PartyTricks,
	# WinningLotteryNumbers
	# GuiltyPleasure?
	Blackmail,
	InsiderTradingTips,
	NuclearCodes,
	AppIdeas,
	Count,
}

"""
Tree ideas:

section 2:
Jokes       >   Party Tricks    >   Rizz
				Passwords       ^

Jokes       >   Passwords > WinningLotteryNumbers/Blackmail
Sob Stories ^        Rizz? ^

WinningLotteryNumbers/Blackmail > Big Sob Stories
Jokes                           ^

WinningLotteryNumbers/Blackmail > Big Jokes
Sob Stories                     ^

Sob Stories > Energy

section 3:
InsiderTradingTips > Nuclear Codes
Rizz               ^ 

Nuclear Codes >  AppIdeas
Sob Stories   ^







section 1
*> Jokes
Jokes > gate to section 2

section 2
*> Sob Stories
Jokes + Sob Stories > Passwords

Passwords + Jokes > Jokes multiplier?



*> Party Tricks?
Jokes + PartyTricks > Rizz

Rizz + Lots of Sob Stories

Lots of (Rizz + Passwords) > Nuclear Codes?

"""

static func name(type):
	match type:
		SocialResource.Type.Jokes:
			return "Jokes"
		SocialResource.Type.SobStories:
			return "Sob Stories"
		SocialResource.Type.Passwords:
			return "Passwords"
		SocialResource.Type.Rizz:
			return "Rizz"
		SocialResource.Type.PartyTricks:
			return "Party Tricks"
		SocialResource.Type.Blackmail:
			return "Blackmail"
		SocialResource.Type.InsiderTradingTips:
			return "Insider Trading Tips"
		SocialResource.Type.NuclearCodes:
			return "Nuclar Codes"
		SocialResource.Type.AppIdeas:
			return "App Ideas"
		_:
			return ""
