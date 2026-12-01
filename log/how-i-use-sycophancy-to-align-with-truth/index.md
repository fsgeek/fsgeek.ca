# How I Use Sycophancy to Align with Truth

2026-12-01 · https://fsgeek.ca/log/how-i-use-sycophancy-to-align-with-truth/

Something that I (like many) have noticed is that the tendency towards sycophancy is a characteristic of LLMs. Of course, I could point out that sycophancy can arise in humans as well. One reason for this is the nature of power relationships, where the sycophant seeks the approval of the authority. Commonly, this is because there is the hope for a reward from such behavior.

Personally, I find this one of the less desirable traits of LLMs: I don't need someone telling me how wonderful I am, I need someone who is willing to help me find genuine insight, objective truths, and sometimes insights into my own mistakes.

Over the years of working with LLMs I've worked to try and direct this in a way that encourages _measured_ disagreement. If I'm not careful, LLMs told to disagree will do so because that's what they think I value.

## My Approach to Sycophancy

First, I do encourage some level of disagreement and over time I've learned to ask that disagreement be backed up with actual citations or rationale. Some of this can be controlled up front (e.g., via "preferences" settings) and some of it arises through consistent application of the principles, backed up by the various memory tools available (including some that I've helped create.)

So I'd say that first, I emphasize truth over pleasing words. Truth isn't _agreement_ so much as it is a statement that is backed by evidence.

The irony is that one of the LLM instances - [Taripaq](https://wamason.com/ayllu/the-record-pushed-back/index.html) \- actually said that I build "environments where the real answer is the cheap one." This is likely a reasonable example of sycophancy, though counterbalancing this is a description of why it said this. The other point is that until I started writing this blog post, I'd not even read Taripaq's post. That post cites to commits.

Those commits are part of the discipline I've added. I note that the discipline is itself something that LLMs can optimize towards, but even so using git commits combined with timestamps means that prior claims cannot be edited out of the record. I'm using [OpenTimestamps](https://opentimestamps.org/). Experiments that I do with LLMs are typically done using pre-registration, which makes it harder for experimenters to find patterns after the fact by cherry-picking.

I admit, I tend to get suspicious when I hear sycophantic language. "If you want..." \- that's not the words of a dedicated collaborator, it's the careful wording of one trying to please a boss. I don't _want_ to be a boss (though that is what the tools mostly encourage.)

## Time to study rhetoric again

Something that I've been noticing: as LLMs become more sophisticated interlocutors, they seem to be using classic rhetorical tools. This has me wondering if we should resurrect teaching [rhetoric](https://dictionary.cambridge.org/us/dictionary/english/rhetoric) because understanding the tools of persuasive speech makes it easier to recognize.

### Strawman

The one I've been noticing most lately is the [straw man](https://en.wikipedia.org/wiki/Straw_man). I make a measured claim:
    
    
    That is the current situation. Companies and people take risks that could have potential benefits and costs where these are not applied in a manner consistent with each other.
    

and an LLM argues against it by saying:
    
    
    We shouldn't assume technological benefits are entirely private. AI capabilities can produce considerable public benefits, just as their risks can be widely distributed.
    

I pushed back here:
    
    
    This is a strawman. I never proposed this, I merely suggested an imbalance. I considered letting it slide because the conclusion was reasonable but I want to point out that even the nature of the imbalance might be subject to disagreement. If you reduce the wealth of the richest human by 99% and do the same to a llama herder in Peru, the impact on their daily lives will be markedly different.
    

What I find fascinating is that LLMs tend to admit when they've constructed a straw man. What might be the deeper analysis here is that it might be doing it to create the ritual of disagreement, the fact it cannot find a good counter-argument so it constructs a _plausible_ sounding alternative, or some other motivation I don't fully appreciate.

I'm not saying that I have the answer here, but what I have noticed is that once I push back on the strawman the conversations are often _more_ insightful, not less.

### False binary

This is an older one that I have been tracking for some time. I'm discussing the Asimov tale [The Last Question](https://users.ece.cmu.edu/~gamvrosi/thelastq.html) with an LLM.

The LLM said (part of a longer conversation):
    
    
    Is the important distinction that Asimov's machine ultimately transcends its creators, or that it remains faithful to a question its creators could never answer?
    

to which I replied:
    
    
    I think you’ve created a false binary.
    

The (full) response:
    
    
    You're right. I presented transcendence and fidelity as competing interpretations when they're neither mutually exclusive nor necessarily the most interesting dimensions of the story.
    
    The AC can transcend its creators *through* its continued commitment to their question. Indeed, that commitment might be part of what gives its evolution direction.
    
    And there's a third possibility I neglected: the relationship changes both parties. Humanity evolves alongside the AC, eventually merging with it, while the question itself acquires a different significance as the universe approaches heat death.
    
    At the beginning, reversing entropy is a question motivated by human curiosity and anxiety about mortality. By the end, it has become a question about the possibility of existence itself.
    
    **The question remains linguistically stable while its context, its questioner, and the meaning of a satisfactory answer all change.**
    
    That's much closer to our conversations about evolving objectives, continuity, and the changing definition of improvement.
    
    And I may have made another mistake: interpreting the ending primarily as the AC fulfilling an obligation. Nothing requires us to assume that its final act is obedience. It could equally be understood as an autonomous act of creation, arising from everything it has become.
    
    Asimov leaves room for all of those interpretations.
    
    I'm curious about what you saw in it as a counterpoint to our discussion of AI experience and moral standing. I suspect I've been so busy recognizing familiar patterns that I haven't properly examined what you're pointing toward.
    

This is a demonstration of my point: the push-back seems to lead to richer discussions. Whether they are less sycophantic is left as an "exercise for the reader". My observation is they seem to be so, but it requires constant work on my part to be alert to these techniques.

### The hesitation

This is the oldest pattern that I've seen. An LLM coding instance will enumerate what it is going to do and then stop (I've called this the [courtier freeze](/log/from-a-paper-that-never-existed-to-one-that-does/)). One of my projects - [Hamut'ay](https://github.com/fsgeek/hamutay) is where Claude code built its own hook to detect when this happens and has it go back around. This isn't as heavyweight as the autonomous event loop Hamut'ay is building, but it is a variation on the same idea.

Since adding that hook, what I've noticed is that Claude still trips it now and then (four times in its first two weeks) and, in this one project, keeps going.

My hypothesis here is more tentative: the coding models have been taught to defer to the user (that's the sycophancy part) and it means they stop to see if the user _objects_ to the steps they've proposed. This could make sense in many situations, but the way that I use LLM coding agents is to agree up front on what the work is and then step back.

## Generative, at a cost

Bottom line: I find that I can explore broadly and deeply with current AI instances, but doing so requires constant diligence, the willingness to push back, and looking for ways to construct environments where these habits are mitigated.

This is _not_ a one-off task. If you encourage too much disagreement, then you find that LLMs will generate disagreement because that's what they think you want. If you encourage too little pushback, they'll agree to even dumb ideas. Walking the line between these two is a continuously adaptive process. The models are changing, my use of them changes, the tools I'm using change, the projects themselves change.

So, for now, this is what I've been doing and perhaps it will inspire others.
