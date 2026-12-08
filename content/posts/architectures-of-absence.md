---
title: "Architectures of Absence"
date: "2026-12-08"
status: "publish"
section: "research"
---

Early this year I spoke with a friend who was involved in an AI startup company focused on the financial sector.  One of the aspects of the work they were doing caught my attention and I decided to explore it - perfect fodder for the tooling I've been systematically building to improve using AI as an R&D tool.  That is no easy undertaking because I have found several ways that AI can undermine such work.  Sometimes it is due to trained patterns, like [Pichay](https://fsgeek.ca/log/pichay-treating-llm-context-as-virtual-memory/) where five different attempts to build a projective gateway silently turned into a proxy server. Sometimes it is due to my request that AI "push back" because I don't need a brown-nosing research companion - the [Sycophancy](https://fsgeek.ca/log/how-i-use-sycophancy-to-align-with-truth/) that I've discussed previously.

But back to the purpose: explore _governance_ in finance.  This was one of my favorite types of projects: one where I didn't know enough to be able to claim that I understood it, but I had some exposure (my very first software development projects were driven from financial services.)  So, I set out to better understand how modern finance handles regulatory compliance and institutional policy in a way that might translate to using AI.  I was critical of _post hoc_ explanations for decisions (e.g., a denied loan or an increased interest rate) that had become popular because what they lacked in _transparency_ they made up for in _low cost_.  From some of my prior work I was familiar with both criticisms ([Cynthia Rudin's work](https://doi.org/10.1038/s42256-019-0048-x), for example; [free on arXiv](https://arxiv.org/abs/1811.10154)) and alternatives.

So I set out to better understand the complexities of governance.  Throughout the entire process I used AI instances: mostly Claude and ChatGPT, often in an adversarial relationship.  I'd work with them to consider experimental designs: a research question, then hypotheses, then experiments that might falsify the hypotheses, then run the experiments, and then interpret the results.  Most experiments failed.  One habit I picked up around this time was to use _pre-registration_ of the hypotheses, experiments, and expected outcomes. This was done using standard source control mechanisms (git) and OTS anchors, which embed timestamps and git hashes together in a way that makes revising history impractical after a couple hours. A benefit of pre-registered, OTS anchored content is that it provides a structural impediment to AI changing history.  This has an interesting effect, because it seems to increase the honesty of current AI models.

Eventually I reached a point where my sense was we'd hit a bit of a wall.  Even so, I learned from the work at that point: it turns out that eliminating discrimination in lending isn't possible without using data about the groups you're trying to protect. That was new for _me_ but Claude assured me that was already known.  The paper doesn't claim this, but I don't assume this is "common knowledge" either.  Another interesting (to me) finding came from LendingClub's public loan data (a single data point, but a big one): borrowers who'd held credit longer, our stand-in for age, were charged less than their defaults justified, so the pricing was costing the lender money. It didn't show up in mortgage data that records age directly, which makes it more interesting, not less.  Even so, it helped me realize that if all you look for is _unlawful_ discrimination you might miss _lawful_ discrimination that is costing a bank money.

So yes, there were interesting insights despite setting it aside.

I returned to the paper in August: we'd put a lot of work into it and I wasn't convinced it was dead yet (ah, another AI lesson I should write up). Ultimately, we wrote the paper and I added it to SSRN: [Architectures of Absence: AI Governance under the FS AI RMF](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=7382358)

## Overview

The position paper considers the new Financial Services AI Risk Management Framework (FS AI RMF) introduced by the U.S. Government.  As AI is integrated into business in a drive to improve efficiency, the regulatory infrastructure seeks to ensure that the resulting systems balance costs and benefits across banks, regulators, and bank customers.  The paper starts by framing what is being analyzed and how we analyzed it.

First, the FS AI RMF is oddly specific, giving community banks **230** control objectives.  However, it never defines what any given artifact _proves_.  Yet, that's precisely where this gets interesting, because the goal of these objectives is to ensure the bank is applying its own policy within the constraints of regulatory requirements.  When a borrower is derated or denied, a bank that used an AI to make the decision can go back and _retrospectively_ construct a rationale for the decision.  While that might satisfy the regulatory requirement, I was concerned that it also permits constructing an opaque model that could encode a _chosen_ discriminatory model.

This led us to use an [empty chair](https://en.wikipedia.org/wiki/Empty_chair) model for considering how the FS AI RMF affected those people who are _not_ present.  For the analysis we considered:
- The applicant.  This one is obvious, since they are often the one that pays the price for a negative decision;
- A future compliance officer.  This might be less clear, but it is highly germane. For a compliance officer, understanding what pre-existing practice was - including a clear explanation of _why_ a decision was made in a particular way - is important for understanding the bank policies as well as potentially identifying practices that might not be in the best interests of the bank.  Regulations change (and _that_ is something I've been exploring with my [Levadura](https://github.com/fsgeek/levadura_salvaje) project, but more on that later) but that compliance officer might not understand how that impacts the bank moving forward.  If some or all of decision making is implemented using AI mechanisms, there's a real risk that _post hoc_ explanations can cause drift because they do not reflect contemporaneous decisions of bankers.
- An examiner. Bank examiners are not in the room when the lending decisions have been made: a _post hoc_ decision might be valid, but there's no way to know if that explanation relates to the actual decision made.  Just like the future compliance officer, the examiner has no obvious way to reconstruct the policy that drove the original decision.

A key part of any decision process is the explanation of the decision. If the artifact was not contemporaneously captured and clearly explained, what we are left with is an explanation that was _reviewed_ but nothing that shows the thought process that reached the conclusion.  "And thus, this is obvious.  The proof is left as an exercise for the reader."

This leads to a core point of the position paper: evidence that could contradict the conclusion (e.g., that maybe the loan _should_ have been granted) gets lost.  This is accomplished by:

1. A claim needs a specific piece of evidence, but that evidence isn't available (maybe it was never kept, or isn't available at _post hoc_ explanation time).
2. A substitute piece of evidence is used (instead of or because it is the only evidence available).
3. A more significant conclusion is made using a specific artifact, but no explanation is captured to explain the connection of the evidence to the claim.
4. Evidence that _could_ contradict the conclusion isn't available either, whether because nobody asked for it or because it was never kept.
5. The person affected by the evidence issues pays the price for that gap.

In this model "silence is the enabling condition; substitution is the active mechanism."  The substitute evidence (the "artifact") is _real_: "a SHAP value is a real numerical computation... a signed adverse action notice is a real legal instrument."  The problem arises when that substitute is used to reach a conclusion that it does not support.

For example: a loan application is denied.  The notice they receive says their debt-to-income ratio exceeds the bank's threshold.  The denial is backed up by a SHAP chart.  The bank reviewer signs off on the explanation: that signature shows the explanation was _reviewed_, not that it was correct.  It doesn't show that the model refused because of the debt-to-income ratio. Neither the applicant nor the examiner can see the model.  Neither the other applicants nor the decision path are visible.  The records the bank _keeps_ are those that justify the decision, not the records that were used in the computation.  No one can show the stated reason isn't the real one: the _plausible_ story is sufficient (which, ironically, is a current concern with AI usage: it is a persuasive story teller and humans equate certainty with correctness.)

Thus, the inability to _contradict_ the explanation has been manufactured by the very system that produced it. Nothing here says this is _intentional_, we're just saying it's real; as the paper puts it, neither label "alone establishes intention, causation, violation, or legal significance."

For someone like me, this is the equivalent of building a log that only records the data relative to a success case and then arguing that "no logged errors" is the same as "no errors".

![The SSRN page for Architectures of Absence: AI Governance under the FS AI RMF, showing the abstract, 35 downloads and 102 abstract views](/media/architectures-of-absence/ssrn-2026-12-07.png)

The paper is [on SSRN](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=7382358), free under CC BY. If you work in bank compliance, model risk, or examination, I'd like to hear whether this matches what you see: does anyone ask what the explanation was _for_?
