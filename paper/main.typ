#import "vars.typ": configs
#import "config.typ": settings, cover, includeSection, tableofcontents, abbreviations, illustrations, tables, references, listings

#show: doc => settings(doc)



// frontmatter
// - cover
// - gender notice (if needed)
// - non-disclosure (if needed)
// - table of contents
// - abbreviations
// - images/illustrations
// - tables

#cover()

#set page(numbering: "I", number-align: right)
#set heading(numbering: none)
#counter(page).update(1)

#if (configs.usegendernotice == true) {
  includeSection("frontmatter/gender-notice.typ")// comment out or delete if gender-neutral language is used
}

#if (configs.usecompany == true) {
  includeSection("frontmatter/non-disclosure.typ")// comment out or delete if not needed
}

#tableofcontents()
#abbreviations()
#illustrations()
#tables()
#listings()



// sections
// - introduction
// - theoretical fundamentals
// - custom sections
// - summary

#set page(numbering: "1", number-align: right)
#counter(page).update(1)
#set heading(numbering: "1.1")

#includeSection("sections/introduction.typ")
#includeSection("sections/fundamentals.typ")
#includeSection("sections/summary.typ")



// backmatter
// - addendum
// - references
// - affidavit

#set heading(numbering: none)

#includeSection("backmatter/addendum.typ")
#references()

#include "backmatter/affidavit.typ"
