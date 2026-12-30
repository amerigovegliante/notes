#import "/templates/frontpage.typ": frontpage
#import "/templates/style.typ": style
#import "/templates/index.typ": index

#set text(font: "Google Sans", size: 12pt)

#set page(margin: 0cm)

#frontpage(
  title: "Economics and Management of Innovation",
  professors: "Prof.ssa Sedita Silvia Rita, Prof. Maghssudipour Amir",
  year: "2026/2027",
  background1: rgb(119, 221, 119),
  background2: rgb(180, 217, 239)
)

#show: style

#pagebreak()

#index()

#pagebreak()

#set page(numbering: "1")
#counter(page).update(1)

= The Role of Innovation in the Evolution of the Capitalist System

== The Importance of Technological Innovation

- *Technological innovation*: Bringing a new device, method, or material into use for commercial or practical goals.

In many industries it is now the main driver of competitive success: often a third or more of a firm's sales and profits comes from products developed in the last five years.

- _Why has it become so important?_

  - *Globalization of markets*: Foreign competition pushes firms to innovate continuously. New products protect margins, while process innovations cut costs.

  - *Information technology*: Computer-aided design and manufacturing speed up development. Flexible manufacturing makes short production runs affordable and reduces the weight of economies of scale.

- *Consequences*: Firms can offer many product variants and cover almost any niche. Those who speed up raise the bar for everyone, so development cycles shrink, launches become more frequent, and markets more segmented. The result is shorter life cycles and fast product obsolescence.

== The Impact on Society

- *Benefits*: More goods and services available worldwide, more efficient production of food and other necessities, better medical treatments, easier travel and communication.

- *Economic growth*: The overall effect can be seen in *GDP*, the total annual output of an economy. Its historical growth cannot be explained only by the growth of labor and capital.

  - *Solow residual*: The unexplained part of growth, which represents technological change. Innovation makes it possible to get more output from the same labor and capital. At first, researchers tried to attribute it to measurement errors or other variables, but none of them could eliminate it.

- *Externalities*: Costs or benefits that fall on people other than those who generated them.

  - *Positive*: For example, the knowledge produced by research, which spreads and becomes the basis for other innovations.

  - *Negative*: Pollution, resource depletion, and other unintended consequences of technological change.

== Creative Destruction

Technological evolution is *cyclical*: each new technology brings a period of turbulence, then rapid improvement, then diminishing returns, until a new technological discontinuity replaces it.

- *Creative destruction* (Schumpeter): A discontinuity can overthrow the competitive structure of an industry, producing new winners and new losers. Schumpeter saw this process as the *main engine of progress in a capitalist society*.

== Innovation Requires a Strategy

Most of the investment in innovation comes from firms. However, many of them rush into development without a clear strategy: they start more projects than they can support, or projects that do not suit their resources and objectives. The result is long development times and high failure rates.

- *Innovation funnel*: Many ideas enter the process, but very few become successful products.

  - On average, it takes about 3000 raw ideas to get one successful new product.

  - In pharmaceuticals, about one compound in 5000 reaches the market, and only a third of those recover their research costs. At least 1.4 billion dollars and a decade of research are needed.

- *Development times*: From concept to launch, an incremental project takes 33 weeks on average, a more innovative one 57, a radical one 82.

- *Strategic management of innovation*: To improve the success rate, projects must be aligned with the firm's resources and objectives. The firm has to understand the dynamics of innovation in its industry, formulate a strategy, and finally implement it.

#pagebreak()

= Innovation Ecosystems

== Innovation as a System

Innovations come from firms, individuals, universities, government bodies, and nonprofit organizations, but above all from the *links* between them. Networks that combine knowledge and resources from different sources are among the strongest forces behind technological progress.

#figure(
  image("asset/emoi-1.png", width: 55%),
  caption: [
    The sources of innovation as a system
  ],
)

== Collaborative Networks

They include joint ventures, licensing, research associations, joint government programs, networks for technical and scientific exchange, and informal networks. They matter most in *high-tech* industries, where a single organization rarely has all the necessary resources and skills.

- The structure of the network shapes the flow of information and resources, and so the innovative capacity of its members.

- *Position in the network*:

  - *Centrality*: The number of links an organization has. Central players reach more information, and sooner. It usually depends on size and prominence.

  - *Brokerage*: Acting as a bridge between groups that would otherwise be separate. It gives access to diverse information and control over its flow. It does not require being large or famous.

  - *Signal*: For a young or small firm, alliances with important firms act as a guarantee of reputation, and help it obtain funding and other partners.

== Technology Clusters

- *Technology cluster*: A group of firms that are close geographically and linked by a common technology. They may be suppliers, complementors, or research partners of each other (e.g., Silicon Valley for semiconductors, Modena for knitwear).

- _Why does proximity matter?_

  - *Complex* knowledge (with many interdependent parts) and *tacit* knowledge (hard to put in writing) need frequent, close contact to be transferred.

  - Frequent interaction builds *trust* and reciprocity, so firms are more willing to share.

- *Agglomeration economies*: The advantages of being close to each other. A productive cluster attracts new firms, generates spin-offs, and gives rise to specialized suppliers and distributors. It also attracts skilled workers, and the growth in jobs and tax revenue improves infrastructure and services.

- *Downsides*:

  - Local competition weakens pricing power toward customers and suppliers.

  - Competitors can reach proprietary knowledge more easily.

  - Traffic, housing costs, and pollution.

- _Why does knowledge stay local?_ Because most of it is in people's heads, and people do not like to move. Silicon Valley engineers often changed company but stayed in the region.

- *Factors that influence geographic concentration*:

  - _Nature of the technology_: Knowledge base, how well it can be protected, need for interaction.

  - _Industry characteristics_: Market concentration, stage of the life cycle, transportation costs, availability of suppliers and distributors.

  - _Cultural context_: Density of workers and customers, infrastructure, the way the country funds and protects technology.

== Technological Spillovers

- *Spillover*: The benefits of one organization's research extend to other firms or nations. It is a *positive externality* of R&D. A firm's patents and profits are affected by the research spending of other firms and universities in the same area.

- Their likelihood depends on:

  - The strength of protection mechanisms (patents, copyrights, trade secrets).

  - The nature of the knowledge: tacit knowledge hardly crosses the boundaries of the firm.

  - The mobility of workers.

== Modularity and Platform Ecosystems

In many industries the value of a product depends on its *complementary goods*: a smartphone is worth as much as its applications. Instead of producing everything themselves, firms use modularity to create an ecosystem to which many others contribute.

- *Modularity*: How far the components of a system can be taken apart and put together in new ways.

#figure(
  table(
    columns: (1fr, 1.4fr, 1.4fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Aspect*], [*Integrated product*], [*Modular product*],
    ),
    [*Advantages*], [Components made to work together, so higher performance. More control over quality and reliability], [More choice and customization. Product variety while keeping economies of scale on single components],
    [*Suited to*], [Customers who do not want to choose or assemble], [Diverse technological options and heterogeneous customer preferences],
  ),
  caption: [Integrated and modular products compared.]
)

- *Platform ecosystem*: A system of *mutually dependent* players connected by a stable core (the platform), which mediates between components, complementary goods, and end users. The Internet and digitalization have reorganized many industries in this way.

- *A compromise between two extremes*: In pure modularity, third-party components are combined freely, with no mutual specialization. In pure integration, the producer controls everything. In a platform the customer can choose, but the *sponsor* selects and guides the complements.

- _When is a platform convenient?_

  - Customers are diverse and there are many complements, but some guidance on quality is needed.

  - Some integration between platform and complements improves performance.

  - Some important components must be subsidized, because the market alone would not provide them.

  - *Example*: A console must be launched with high-quality games. Producers fund or develop some of them, and control which ones are published.

#figure(
  image("asset/emoi-2.png", width: 65%),
  caption: [
    The platform as a compromise between pure modularity and pure integration
  ],
)

#pagebreak()

= Sources of Innovation

*Innovation* is the practical realization of an idea in a new device or process. It starts from creativity, but it also takes resources and expertise to turn the idea into something useful.

== Creativity

- *Creativity*: The ability to produce something *useful and new*. A work is new if it differs from what already exists and is surprising, meaning that it is not just the next logical step. How new it is also depends on the experience of the person judging it.

- *Individual creativity*: It depends on:

  - *Intellectual abilities*: Intelligence, memory, looking at problems in unconventional ways, recognizing promising ideas, and convincing others.

  - *Knowledge*: Knowing a field helps, but knowing it too well can trap a person in its assumptions. New solutions often come from people in another field.

  - *Personality*: Mainly openness to experience and confidence in one's own abilities.

  - *Intrinsic motivation*: People are more creative when they work on what really interests them. Prizes and money can even reduce creativity.

  - *Environment*: Time to explore alone, tolerance for unusual ideas, little hierarchy, no obligation to reach consensus.

- *Organizational creativity*: It is not just the sum of the creativity of individuals. Structure, routines, and incentives can amplify it or stifle it. Typical tools are idea collection (suggestion box, intranet) and training. Signs of trust and autonomy are often more effective than cash rewards.

  - *Example (Google)*: Engineers can spend 20% of their time on their own projects. Products such as Google Mail and Google News were born this way.

== Individuals

- *Inventors*: The most prolific ones know several fields well, are curious and more interested in problems than in solutions, question assumptions, and see knowledge as a single whole. A good inventor is not necessarily a good entrepreneur, but the most famous ones are both.

- *Serial breakthrough innovators*: They share some traits:

  - A feeling of detachment from others, which leads them to challenge the rules.

  - Extreme confidence that they can overcome obstacles (*self-efficacy*).

  - Idealism: they pursue something they consider important, even if failure is likely.

  - Modest beginnings and very hard work.

  - They are often self-taught.

  Some traits are hard to imitate, but ambition and self-efficacy can be nurtured.

- *Users*: They know their own needs in depth and have an interest in satisfying them. They often innovate for personal use, with no intention of profiting from sales. They can modify existing products, suggest ideas to producers, or build the product themselves.

  - *Example*: Some doctors used Super Glue to repair the skin of injured people, and this pushed the company to develop a tissue adhesive.

== Firms

Firms consider in-house research their most important source. In most developed countries they carry out the largest share of R&D.

#figure(
  table(
    columns: (1fr, 2.4fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Activity*], [*Purpose*],
    ),
    [*Basic research*], [Expand scientific knowledge for its own sake, with no immediate commercial application],
    [*Applied research*], [Expand knowledge for a specific application or need],
    [*Development*], [Apply knowledge to obtain useful devices, materials, or processes],
  ),
  caption: [Research and development.]
)

- *Science-push*: Innovation moves in a straight line from scientific discovery to invention, production, and marketing. It turned out to fit real cases poorly.

- *Demand-pull*: Innovation starts from what potential users ask for. This model is also too simple, because each phase can have a different balance between the two forces.

- Successful innovators use *several sources together*: in-house research, customers, other firms (competitors, suppliers, complementors), universities, and government laboratories.

- *Collaborations*: The most frequent are with customers, suppliers, and universities.

  - *Complementors*: Producers of complementary goods. A firm can be a competitor and a complementor at the same time.

- _Do external sources replace in-house research?_ No, they are *complements*. Firms that do research are also those that use external networks the most, because they build their own *absorptive capacity*, the ability to recognize, assimilate, and use new knowledge.

== Universities, Government, and Nonprofits

- *Universities*: In the United States they are the main performers of basic research. They contribute through publications and *technology transfer offices*, which bring inventions from research to the market. The revenues are still small compared with spending, but they are growing.

- *Government*: It does research in its own laboratories and funds that of others through grants and loans. It also creates:

  - *Science parks*: Districts that encourage collaboration between government, universities, and firms.

  - *Incubators*: They help new businesses that would otherwise lack adequate funding or advice.

- *Private nonprofit organizations*: Research institutes, hospitals, foundations, associations. Some do research, some fund it, some do both.

- *Grand innovation prizes*: Sums of money offered for a specific result. They are useful where patents are not very effective, where development takes too long to be convenient, or where the benefits are so widespread that nobody would invest enough. The total investment of the participants can be much higher than the prize.

#pagebreak()

= Types of Innovation

== The Four Dimensions

- *Product or process*:

  - *Product*: It concerns the goods and services the firm offers.

  - *Process*: It concerns the way the firm works, for example its production or marketing techniques. It aims at efficiency or quality.

  - They often go together: a new process makes new products possible and vice versa. A product innovation for one firm can be a process innovation for another.

- *Radical or incremental*: It depends on how far the innovation departs from existing practices.

  - *Radical*: Very new and different from previous solutions. It involves more risk, because feasibility, reliability, costs, and demand are uncertain.

  - *Incremental*: A relatively small change to what already exists.

  - Radicalness is *relative*: it can change over time and with the observer.

- *Competence-enhancing or competence-destroying*: It depends on the point of view of the single firm.

  - *Competence-enhancing*: It relies on what the firm already knows and makes it more valuable (e.g., each new generation of processors or smartphones).

  - *Competence-destroying*: It does not rely on existing competencies, or it makes them obsolete (e.g., the calculator for a slide rule producer, while for electronics producers it enhanced their competencies).

- *Architectural or component*: Almost all products are systems of components, which are in turn made of components.

  - *Component (modular)*: It changes one or more components without significantly modifying the configuration of the system. Knowing that component is enough.

  - *Architectural*: It changes the design of the system or the way its parts interact. It requires understanding how the components are linked, and has wider effects on competitors and users.

- *Using the dimensions*: They are not independent. Architectural innovations tend to be seen as more radical and more competence-destroying than component ones. They are also relative: the electric car is radical for a producer of combustion engines, but may look incremental to the customer.

== S-Curves

=== Technology Improvement
\
If performance is plotted against the *effort* and money invested, improvement is slow at first, then speeds up, then slows down.

- *Start*: The basic principles are poorly understood and many paths lead nowhere.

- *Acceleration*: Knowledge grows and the technology attracts more developers.

- *Slowdown*: The technology gets close to its natural limits and each improvement costs more.

#figure(
  image("asset/emoi-3.png", width: 50%),
  caption: [
    S-curve of technology performance
  ],
)

- #underline()[*Note*]: Time should not be put on the horizontal axis without care. If effort is not constant, the curve can hide the real relationship.

- *Discontinuous technology*: It meets a similar need starting from a completely new knowledge base (e.g., from chemical to digital photography). It can interrupt the previous curve before it reaches its limits.

  - At first it may perform worse, so existing firms hesitate to switch. But if it offers more potential for the same effort, it tends to replace the old one in the long run.

=== Technology Diffusion
\
Plotting the cumulative number of *adopters* over time gives another S-curve: adoption is slow while the technology is unfamiliar, speeds up when it reaches the mass market, and slows down when the market is saturated.

- It can take much longer than the diffusion of information, because it requires complex knowledge and *complementary resources*.

- Diffusion brings learning and scale effects, so the price falls and adoption speeds up further.

#figure(
  table(
    columns: (1fr, 0.6fr, 2.4fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Category*], [*Share*], [*Characteristics*],
    ),
    [*Innovators*], [2.5%], [Adventurous, comfortable with complexity and uncertainty, with ample resources. They bring new ideas into the social system],
    [*Early adopters*], [13.5%], [Well integrated and respected, they are the real *opinion leaders*. Others turn to them for advice],
    [*Early majority*], [34%], [They adopt slightly before the average. They interact a lot with others, but are usually not opinion leaders],
    [*Late majority*], [34%], [Skeptical, they adopt under pressure from others. They may have few resources],
    [*Laggards*], [16%], [They decide on the basis of past experience and must be sure that the innovation will not fail],
  ),
  caption: [Adopter categories (Rogers).]
)

=== Limits as a Forecasting Tool
\
A firm could use the S-curve to understand when to move to a new technology. However, there are some limits:

- The true limits of a technology are rarely known in advance.

- The shape of the curve is not fixed: changes in the market, in components, or in complementary technologies can shorten or extend it, and firms themselves can influence it.

- Whether switching pays off also depends on the advantages of the new technology, its fit with the firm's competencies, and how fast it spreads.

== Segment Zero

Technology often improves *faster* than customer needs grow. This has two consequences:

- A technology created for the mass market can end up offering more than needed, and firms move toward the high end, where margins are higher.

- Firms that serve the low end (*segment zero*) with simpler technologies improve too, and can reach the needs of the mass market *at a much lower price*, taking customers away from the premium technology.

- *Example*: Smartphone operating systems threatened Microsoft's dominance in computers.

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align: horizon,
    image("asset/emoi-4.png", width: 95%),
    image("asset/emoi-5.png", width: 95%),
  ),
  caption: [
    Trajectories of technology and customer needs (left), and low-end technology reaching the mass market (right)
  ],
)

== Technology Cycles

- *Utterback and Abernathy model*:

  - *Fluid phase*: Both the technology and the market are uncertain. Products are rough, expensive, or unreliable, but good enough for some niches. Firms try out different configurations.

  - *Dominant design*: Producers and customers converge on a stable architecture.

  - *Specific phase*: Firms focus on process innovations and incremental improvements, specific to that design.

- *Anderson and Tushman model*: The cycle is triggered by a *technological discontinuity*.

  - *Era of ferment*: The new technology replaces the old one, and different designs compete with each other.

  - *Era of incremental change*: Once the dominant design is selected, the focus moves to efficiency and market penetration, with more models and price ranges. Firms build knowledge tied to the dominant design, so they struggle to recognize and face the next discontinuity.

#figure(
  image("asset/emoi-6.png", width: 50%),
  caption: [
    The technology cycle
  ],
)

- *Observations on the dominant design*:

  - It always emerges, except when the next discontinuity comes too early or when several producers patent their own technologies and refuse to license them.

  - It never has the same form as the initial discontinuity.

  - It is never the most advanced technology: it is the set of features that best satisfies most of the market.

#pagebreak()

= Innovation and Business Strategy

== Defining the Strategic Direction

=== External Analysis
\
- *Porter's five forces model*: It assesses how attractive an industry is, or the threats and opportunities for a single firm.

  + *Existing rivalry*: It depends on the number and size of competitors, differentiation, demand conditions, and *exit barriers*.

  + *Threat of new entrants*: It depends on how attractive the industry is and on *entry barriers* (start-up costs, brand loyalty, regulation, possible retaliation).

  + *Bargaining power of suppliers*: It is high if they are few, if changing them is expensive (*switching costs*), or if they can integrate forward.

  + *Bargaining power of buyers*: It follows the same criteria, seen from the opposite side.

  + *Threat of substitutes*: Products that are not direct competitors, but do the same job for the customer.

  - *Role of complements*: Recently added as a sixth force. What matters is how important they are, whether they are available, and who profits from them.

#figure(
  image("asset/emoi-9.png", width: 60%),
  caption: [
    Porter's five forces plus complements
  ],
)

- *Stakeholder analysis*: It identifies who has an interest in the firm, what they want, what resources they bring, and what claims they can make. It can be *strategic* (effects on financial performance) or *normative* (ethical and moral issues).

=== Internal Analysis
\
- *Value chain*: The strengths and weaknesses of each activity are assessed.

  - *Primary*: Inbound logistics, operations, outbound logistics, marketing and sales, service.

  - *Support*: Procurement, human resource management, technology development, infrastructure.

#figure(
  image("asset/emoi-10.png", width: 65%),
  caption: [
    Porter's value chain
  ],
)

- *Sustainable competitive advantage*: A resource can create it if it is *rare, valuable, durable, and inimitable*. It is hard to imitate when it is:

  - *Tacit*: It cannot be put in writing.

  - *Path dependent*: Tied to a particular sequence of historical events.

  - *Socially complex*: It comes from the interaction of several people.

  - *Causally ambiguous*: It is not clear how the resource produces the result.

- *Big data*: Large datasets make it possible to find relationships that traditional market research would not reveal. However, the firm should start from its important problems and treat data as an investment, not just analyze what it already has.

=== Core Competencies and Dynamic Capabilities
\
- *Core competency*: An integrated combination of abilities that sets the firm apart. It is not just a technology. Several competencies can support one business unit, and several business units can use the same competency.

  - *Test*: Does it really differentiate the firm? Does it go beyond a single business? Is it difficult to copy?

  - Few firms lead in more than five or six core competencies.

#figure(
  image("asset/emoi-11.png", width: 55%),
  caption: [
    Core competencies, core products, business units, and end products
  ],
)

- *Core rigidities*: What the firm excels at can make it rigid. Incentives and culture reward current competencies and hinder the development of new ones.

- *Dynamic capabilities*: They allow the firm to quickly reconfigure its structure and routines in response to change. They are not tied to specific products or technologies.

=== Strategic Intent
\
- *Strategic intent*: An ambitious long-term goal (10-20 years) that builds on existing competencies but stretches them. It looks at future markets and not only at current ones. Once it is defined, the firm identifies the *gap* between the resources it has and those it needs.

- *Blue ocean strategy*: Instead of competing on the same dimensions as everyone else (*red ocean*), the firm creates an uncontested market space through differentiation based on innovation, breaking the trade-off between value and cost. It asks which factors of the industry to *eliminate, reduce, raise, and create*.

- *Balanced scorecard*: It measures results from four perspectives, not only the financial one: *financial*, *customer*, *internal*, *innovation and learning*.

== Choosing Innovation Projects

Resources are limited, so almost all firms must choose between valid projects (*capital rationing*). The budget is often a percentage of sales, called *R&D intensity*.

- *Funding new firms*: The technology, the idea, and often the management of a start-up are unproven, so capital costs more. The sources are: family, friends, and credit cards, government funds, *angel investors* (private individuals, usually up to one million dollars), *venture capital*, and *corporate venture capital* (firms with a strategic interest in the technology).

=== Quantitative Methods
\
- *Net present value (NPV)*: The difference between the present value of cash inflows and that of cash outflows, discounted at a rate $r$. If it is greater than 0, the project generates wealth. $ "NPV" = "PV of cash inflows" - "PV of cash outflows" $

  - *Annuity of $C$ for $t$ periods*: $ "PV" = C dot frac(1 - 1 \/ (1+r)^t, r) $

  - *Perpetuity*: $"PV" = C \/ r$.

  - *Discounted payback period*: The time needed to break even using discounted cash flows.

  - *Example*: Four yearly cash flows of 1000 dollars at 6% are worth 3465.11 dollars today. With an initial investment of 2000, payback comes after a little more than two years and two months.

- *Internal rate of return (IRR)*: The rate that makes the NPV equal to 0. It is compared with the required return.

- *Limits*: These methods give concrete results and account for time and risk, but they are only as good as the initial estimates. They penalize long-term or risky projects, and may miss strategic value.

- *Real options*: Investing in R&D is like buying an option: the cost of research is the price of the option, the later investment to commercialize is the exercise price, and the returns are the value of the stock. This approach captures future opportunities and learning better.

  - *Limits*: Often the option cannot be bought at a low price, because the full investment is needed to find out whether the technology works. Moreover, unlike a stock, the value depends on the behavior of the investor.

=== Qualitative Methods
\
- *Screening questions*: They structure the discussion around three topics.

  - _Role of the customer_: Market, use, compatibility, ease of use, distribution, and pricing.

  - _Role of capabilities_: Existing competencies, competitors' capabilities, future capabilities.

  - _Project timing and cost_.

- *R&D portfolio*: A map of projects by degree of change and time to payoff.

#figure(
  table(
    columns: (1fr, 2.4fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Project type*], [*Description*],
    ),
    [*Advanced R&D*], [Comes before commercial development and creates leading-edge strategic technologies],
    [*Breakthrough*], [Products built on revolutionary technologies],
    [*Platform*], [Fundamental improvements in cost, quality, and performance over the previous generation],
    [*Derivative*], [Incremental modifications of the platform for different niches],
  ),
  caption: [Project types in the portfolio.]
)

  - A firm with moderate growth might devote 10% of its budget to breakthrough innovation, 30% to platforms, and 60% to derivatives. Too many derivatives leave the firm unprepared when the market changes, too many advanced projects create cash problems.

#figure(
  image("asset/emoi-12.png", width: 60%),
  caption: [
    R&D portfolio map
  ],
)

- *Q-sort*: Each participant ranks a set of cards, one per project, according to various criteria. Its main use is to structure the discussion.

=== Combined Methods
\
- *Conjoint analysis*: It statistically derives the weight people give to single attributes, starting from their ratings of complete products. It is used to understand what customers value (e.g., Marriott used it to design the Courtyard hotels).

- *Data envelopment analysis (DEA)*: It compares projects using criteria with different units of measure, by computing their distance from a hypothetical *efficiency frontier*.

== Collaboration Strategies

#figure(
  table(
    columns: (1fr, 1fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Why develop alone*], [*Why collaborate*],
    ),
    [Capabilities are already available, or there are no suitable partners], [Acquire capabilities and resources quickly],
    [Protect proprietary technologies], [Increase flexibility and reduce fixed investments],
    [Control how the technology is developed and used], [Learn from partners],
    [Build and renew the firm's own capabilities], [Share costs and risks],
    [], [Create a coalition around a common standard],
  ),
  caption: [Solo development and collaboration.]
)

- *Strategic alliance*: A formal or informal relationship, usually temporary. It can serve to *combine* complementary capabilities or to *transfer* them between partners, and the firm can manage single alliances or a whole network.

- *Joint venture*: An alliance with a significant equity investment from the partners, which often creates a new entity.

- *Licensing*: The *licensee* obtains the rights to use the technology of the *licensor*. The licensor gives up monopoly rents, but gets steady royalties and discourages competitors from developing their own technologies.

- *Outsourcing*: Assigning activities to other firms, such as contract manufacturers. It provides flexibility and avoids fixed investments, but too much of it means losing learning opportunities and can hollow out the firm.

- *Collective research organizations*: Several organizations work together on large or risky projects, especially in basic science.

#figure(
  table(
    columns: (1.5fr, 0.9fr, 0.9fr, 0.9fr, 1.1fr, 1.1fr, 1.1fr),
    inset: 5pt,
    align: horizon,
    table.header(
      [*Mode*], [*Speed*], [*Cost*], [*Control*], [*Uses existing skills*], [*Builds new skills*], [*Accesses others' skills*],
    ),
    [*Internal development*], [Low], [High], [High], [Yes], [Yes], [No],
    [*Strategic alliances*], [Varies], [Varies], [Low], [Yes], [Yes], [Sometimes],
    [*Joint ventures*], [Low], [Shared], [Shared], [Yes], [Yes], [Yes],
    [*Licensing in*], [High], [Medium], [Low], [Sometimes], [Sometimes], [Sometimes],
    [*Licensing out*], [High], [Low], [Medium], [Yes], [No], [Sometimes],
    [*Outsourcing*], [Medium-high], [Medium], [Medium], [Sometimes], [No], [Yes],
    [*Collective research*], [Low], [Varies], [Varies], [Yes], [Yes], [Yes],
  ),
  caption: [Development modes compared.]
)

- *Choosing a partner*:

  - *Resource fit*: Resources can be *complementary* (different) or *supplementary* (similar, to gain market power or economies of scale).

  - *Strategic fit*: Compatible objectives and styles. The alliance between GM and Daewoo failed because the former wanted to cut costs and the latter to develop new technologies.

  - Too many collaborations reduce the ability to manage them, up to negative returns.

- *Governance*: Clear but flexible rules, stricter when more resources are at risk.

  - *Alliance contracts*: They set rights, obligations, and legal remedies.

  - *Equity ownership*: It aligns incentives and gives a sense of ownership.

  - *Relational governance*: It relies on trust and reputation, built by working together over time.

== Organizing for Innovation

- *Firm size*: Schumpeter argued that large firms are more effective innovators.

  - *Advantages*: Access to funding, R&D costs spread over more sales, economies of scale and learning in research, better developed complementary activities, ability to take on large and risky projects.

  - *Disadvantages*: Loss of managerial control, weaker individual motivation, inertia, slow decisions. For this reason many large firms split into smaller units.

- *Structural dimensions*:

  - *Centralization*: How much decision-making stays at the top. Centralized R&D exploits economies of scale and spreads technologies across the whole firm. Decentralized R&D is closer to market needs, but risks duplicating efforts. The effect on innovation is ambiguous.

  - *Formalization*: How much the firm relies on rules, procedures, and written documents.

  - *Standardization*: How uniformly activities are carried out.

#figure(
  table(
    columns: (1fr, 1.4fr, 1.4fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Aspect*], [*Mechanistic structure*], [*Organic structure*],
    ),
    [*Formalization and standardization*], [High], [Low],
    [*Strengths*], [Efficiency, reliability, large-volume production], [Creativity, experimentation, adaptation],
    [*Limits*], [Stifles creativity], [Less consistency and efficiency],
  ),
  caption: [Mechanistic and organic structures.]
)

#figure(
  image("asset/emoi-13.png", width: 70%),
  caption: [
    Centralized (left) and decentralized (right) R&D
  ],
)

- *Ambidextrous organization*: It combines the two models, with divisions that have different structures or by alternating structures over time. *Skunk works* are an example: development groups that are almost independent from the parent company.

- *Loosely coupled organizations*: Activities are coordinated through shared objectives and standard interfaces, even between different firms. They work thanks to the lower coordination costs brought by information technology. They are not suitable when intense coordination is needed, or a frequent exchange of tacit or complex knowledge.

- *Culture and norms that foster innovation*:

  - Meritocracy, flexibility, and autonomy.

  - No obligation to reach consensus, which would kill original ideas.

  - Individual ideation before group work.

  - Making failure less costly.

  - Idealistic goals, which give work a higher meaning.

- *Multinational firms*:

#figure(
  table(
    columns: (1fr, 1.6fr, 1.6fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Strategy*], [*How it works*], [*Effects*],
    ),
    [*Center-for-global*], [All R&D in a single center, then spread worldwide], [Coordination and economies of scale, but little attention to local markets],
    [*Local-for-local*], [Each division innovates for its own market], [Response to local needs, but duplication and innovations that do not spread],
    [*Locally leveraged*], [Each division innovates, and the firm tries to spread the results], [Uses local ideas elsewhere],
    [*Globally linked*], [Decentralized but coordinated R&D, with a precise role for each division], [Uses diverse resources for global objectives],
  ),
  caption: [International innovation strategies.]
)

== The New Product Development Process

- *Three objectives*, sometimes in conflict:

  + *Maximize the fit with customer needs*.

  + *Minimize development time*: It helps the firm reach the market earlier, limits costs, and makes it possible to update the product quickly. However, too much haste can reduce quality.

  + *Control costs*.

- *Phases of the process*:

#figure(
  table(
    columns: (1fr, 1fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Phase*], [*Main contribution*],
    ),
    [*Opportunity identification*], [R&D and marketing],
    [*Concept development*], [R&D and marketing],
    [*Product design*], [R&D],
    [*Process design*], [Manufacturing],
    [*Commercial production*], [--],
  ),
  caption: [Phases of new product development.]
)

- *Between the phases*: In the sequential process, managers decide at each gate whether to go on, send the project back, or stop it. The weak point is product design: if R&D does not talk to manufacturing, nobody notices that a feature is hard to produce, and the project goes back and forth between product and process design.

- *Concurrent engineering*: A form of parallel process that also plans the later stages of the product's life, such as maintenance and disposal.

- *Sequential or partly parallel process*: In the first, each phase starts when the previous one ends, and production problems emerge late. In the second, phases overlap, so coordination improves and times shrink. In uncertain markets, however, it can be risky to start designing the process before the product is defined.

#figure(
  image("asset/emoi-14.png", width: 65%),
  caption: [
    Sequential and partly parallel development processes
  ],
)

- *Project champion*: A senior manager with the power to obtain resources and defend the project. The risk is a loss of objectivity: *escalating commitment* leads to continuing projects that no longer have value, and others may not dare to criticize them.

- *Involving customers and suppliers*:

  - *Lead users*: Customers with the same needs as the rest of the market, but months or years ahead of it, who would gain a lot from a solution. Involving them can be faster and cheaper than traditional research.

  - *Beta testing*: Users try an early working prototype and give feedback.

  - *Agile development*: The product is divided into small features, built in short *sprints* by autonomous teams (*scrum*) and shown to customers right away.

  - *Suppliers*: They can suggest alternative or cheaper components.

  - *Crowdsourcing*: A challenge proposed to a large group of people, who contribute for a reward or out of personal motivation.

- *Tools*:

  - *Stage-gate*: It divides the project into phases separated by checkpoints (*gates*), where the firm decides whether to continue, stop, or revise. Each phase costs more than the previous one, so spending grows only when uncertainty falls.

  - *Quality function deployment (house of quality)*: A matrix that links customer needs to technical characteristics. It creates a common language between marketing, engineering, and manufacturing.

  - *Design for manufacturing*: Design rules that make the product easy to produce, such as reducing the number of parts.

  - *FMEA* (failure modes and effects analysis): Possible failures are listed and rated by severity, likelihood, and difficulty of detection. The product of the three scores is the *risk priority number*. For example, $5 dot 4 dot 3 = 60$.

  - *CAD, CAE, and CAM*: Computer-aided design, testing, and manufacturing.

#figure(
  image("asset/emoi-15.png", width: 65%),
  caption: [
    Stage-gate process from idea to launch
  ],
)

#figure(
  image("asset/emoi-16.png", width: 60%),
  caption: [
    House of quality for a car door
  ],
)

- *Measuring results*: Both the process (times, deadlines and budgets met, projects completed) and innovation as a whole (return on innovation, sales goals reached, share of revenue from recent products) are evaluated.

== Development Teams

- *Size*: A large group has more expertise, but also higher coordination costs and *social loafing*, when people put in less effort and count on the others.

- *Why group brainstorming holds ideas back*: People censor themselves for fear of being judged, forget ideas while waiting for their turn, and the group tends to choose feasible ideas instead of original ones. It is better to leave time to work alone first.

- *Composition*: *Cross-functional* teams bring together R&D, marketing, and manufacturing. Diversity brings more knowledge and more external contacts, but makes mutual understanding harder. These difficulties decrease with long-term contact and incentives to cooperate.

#figure(
  table(
    columns: (1.2fr, 1fr, 1fr, 1.1fr, 1.1fr),
    inset: 6pt,
    align: horizon,
    table.header(
      [*Characteristic*], [*Functional*], [*Lightweight*], [*Heavyweight*], [*Autonomous*],
    ),
    [*Project manager*], [None], [Junior or middle], [Senior], [Senior],
    [*Manager's power*], [--], [Low], [High], [Very high],
    [*Time dedicated*], [Up to 10%], [Up to 25%], [100%], [100%],
    [*Duration*], [Temporary], [Temporary], [Long but temporary], [Permanent],
    [*Who evaluates members*], [Functional heads], [Functional heads], [Project manager and functional heads], [Project manager],
    [*Cross-functional integration*], [Low], [Moderate], [High], [High],
    [*Conflict with functions*], [Low], [Low], [Moderate], [High],
    [*Suited to*], [Some derivatives], [Derivatives], [Platforms and breakthroughs], [Platforms and breakthroughs],
  ),
  caption: [Team types.]
)

#figure(
  image("asset/emoi-17.png", width: 65%),
  caption: [
    Structure of the four team types
  ],
)

- *Management*: The leader must suit the type of team. Heavyweight and autonomous teams need someone with authority, able to manage conflict and to speak the language of the different functions.

  - *Project charter*: It defines the mission and the measurable goals.

  - *Contract book*: It defines the plan, the resources, and the schedule. Signing it strengthens commitment and the sense of ownership.

- *Virtual teams*: People far from each other who collaborate through information technology. They make it possible to bring rare skills together, but make trust, conflict management, and the exchange of tacit knowledge harder. Radical or architectural innovations need more centralization, while incremental or modular ones can be more decentralized.

#pagebreak()

= Innovation and Competition

== Standards Battles

- *Dominant design*: The architecture that dominates a product category, usually with at least 50% of the market. It is a *de facto standard*, even if nobody imposes it.

- *Increasing returns to adoption*: The more a technology is adopted, the more valuable it becomes. This is why many markets converge on a single design. There are two causes:

  - *Learning effects*: The more a technology is used, the better and cheaper it gets. $ y = a x^(-b) $ where $y$ is the labor hours needed to produce the $x$-th unit, $a$ those for the first unit, and $b$ the learning rate. Accumulated knowledge and absorptive capacity also matter, so those who fall behind struggle to catch up.

  - *Network externalities*: The value of a good to one user grows with the number of other users, that is, with the *installed base*. Beyond physical networks (telephones, railways), it depends on compatibility and complementary goods.

- *Self-reinforcing cycle*: A large installed base attracts producers of complements, and many complements attract new users. This is the case of Windows.

- *Regulation*: Sometimes the government imposes a standard, to guarantee compatibility to consumers.

- *Winner-take-all markets*: The result is often a natural monopoly. The firm that imposes its standard earns large profits and influences the next generations, while the others may be locked out. The path is *path dependent*: early events matter a lot, even random ones, so the best technology does not always win.

=== The Dimensions of Value
\
- *Stand-alone value*: What the technology offers by itself. The *buyer utility map* analyzes it by crossing six levers (productivity, simplicity, convenience, risk, image, environmental friendliness) with the stages of the customer experience (purchase, delivery, use, supplements, maintenance, disposal).

- *Network externality value*: It depends on the installed base and on the availability of complementary goods.

- To beat an existing standard, a new technology must offer a stand-alone value higher than the *overall* value of the other one, or be *compatible* with its installed base and complements.

- *Perceptions and expectations*: Customers also judge by perceived and expected value. Firms can influence them with advertising and preannouncements, up to *vaporware*, products that are announced but do not exist yet.

=== One Winner or More?
\
The value of network externalities often follows an S-curve with respect to market share: it grows little at first, then fast, then levels off.

- If the benefits are reached only with a high share, the market tends toward a single design.

- If a *minority share* is enough to reach them, several designs can coexist, as with video game consoles.

- _Are winner-take-all markets good for consumers?_ Network benefits grow with market share, but so do *monopoly costs*: higher prices, less variety, less innovation. When these costs exceed the benefits, the share is too high for the welfare of consumers.

#figure(
  image("asset/emoi-7.png", width: 50%),
  caption: [
    Network externality benefits and monopoly costs
  ],
)

== Timing of Entry

- *First mover*: The first to sell in a new category.

- *Early follower*: Enters early, but not first.

- *Late entrant*: Enters when the product reaches the mass market, or later.

#figure(
  table(
    columns: (1fr, 1fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*First-mover advantages*], [*First-mover disadvantages*],
    ),
    [Brand loyalty and technological leadership], [Research and development costs, including paths that fail],
    [Early access to scarce assets (locations, permits, patents, channels)], [Suppliers and distribution channels not yet developed],
    [Switching costs that hold customers], [Immature enabling technologies and complements],
    [Increasing returns to adoption], [Uncertainty about customer needs],
  ),
  caption: [Advantages and disadvantages of entering first.]
)

- *What the data show*: Pioneers fail in about 47% of cases and have an average share of 10%. *Early leaders*, who enter later but lead the first growth phase, reach almost three times as much.

  - *Examples*:

    - *Followers that won*: Microsoft Excel over VisiCalc in spreadsheets, Facebook over SixDegrees.com in social networks, Nintendo over Magnavox in video game consoles.

    - *First movers that won*: Intel in microprocessors, Pilkington in float glass, Polaroid in instant cameras.

- *Factors that determine the best moment*:

  + _How certain are customer preferences?_ The more certain they are, the better it is to enter early.

  + _How much does it improve on the previous solution?_ A large improvement is accepted faster.

  + _Are the enabling technologies mature?_ If not, it is better to wait.

  + _Are complementary goods available?_ If they are missing and the firm cannot create them, early entry is unlikely to succeed.

  + _How high is the threat of new competitors?_ With low barriers it is better to move earlier.

  + _Are there increasing returns?_ Letting others get ahead is very risky.

  + _Can the firm bear the initial losses?_ A long time may pass before takeoff. Those with many resources can also enter later and catch up.

  + _Does it have the resources to speed up market acceptance?_

  + _Can its reputation reduce the uncertainty_ of customers, suppliers, and distributors?

- *Fast development cycles*: They give more choice. The firm can enter early and then quickly improve the product using customer reactions, adding the advantages of the second mover to those of the first.

== Protecting Innovation

- *Appropriability*: How much of the profit from its own innovation a firm manages to capture. It depends on how easy the innovation is to imitate, and so on the nature of the technology (tacit or socially complex knowledge) and on the strength of protection.

#figure(
  table(
    columns: (0.9fr, 1.5fr, 2fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Tool*], [*What it protects*], [*Characteristics*],
    ),
    [*Patent*], [Inventions: products, processes, designs], [The invention must be *useful, novel, and not obvious*. In exchange, the knowledge becomes public],
    [*Trademark*], [Words, symbols, and other signs that show where a good comes from], [It arises from legitimate use. Registration gives further advantages and can last as long as the mark is used],
    [*Copyright*], [Original literary, artistic, and musical works], [It arises with the work. In the United States it lasts for the author's life plus 70 years],
    [*Trade secret*], [Confidential business information], [It must not be generally known, must have value because it is secret, and must be protected with reasonable measures],
  ),
  caption: [Protection tools.]
)

- *International protection*: There is no world patent, but some treaties simplify applications: the *Paris Convention* (equal treatment and right of priority) and the *Patent Cooperation Treaty* for patents, the *Madrid Union* for trademarks, the *Berne Convention* for copyright.

- *Patent strategies*: A patent can be used to produce, to grant licenses, to be sold, or to limit competitors.

  - *Patent trolling*: Using patents only to get money from other firms through lawsuits.

  - *Patent thicket*: A tangle of overlapping patents that hinders competition and innovation. To defend themselves, firms buy large bundles of patents.

- *Effectiveness*: It varies between industries. Patents work well in pharmaceuticals, much less in electronics, where they are easy to work around.

  - *Example*: The BIOS of the IBM PC was protected by copyright, but Compaq reproduced its functions without copying the code.

=== Protect or Diffuse?
\
Between *wholly proprietary* and *wholly open* systems there is a continuum, and many firms choose partial solutions, for example through licensing.

#figure(
  table(
    columns: (1fr, 1fr),
    inset: 8pt,
    align: horizon,
    table.header(
      [*Advantages of protection*], [*Advantages of diffusion*],
    ),
    [Higher profits, to be reinvested in development, promotion, and complements], [Faster adoption, because more firms produce and promote the technology],
    [Incentive to bear initial losses in order to impose the standard], [Competition lowers prices and attracts producers of complements],
    [*Architectural control*: deciding the structure, compatibility, and evolution of the technology], [Contributions from external developers],
  ),
  caption: [Protection and diffusion compared.]
)

- *Factors to consider*:

  - _Production and marketing capabilities, and capital_: If they are insufficient, being the only supplier slows adoption. JVC licensed VHS and so overcame its disadvantages compared with Sony.

  - _Industry opposition to a single supplier_.

  - _Resources for internal development_: If they are missing, it is better to use external development.

  - _Control over fragmentation_: Without guidance, incompatible versions appear, as happened with UNIX.

  - _Incentives for architectural control_: They are strong especially if the firm also produces complementary goods.

== Deployment Strategies

The value of an innovation also depends on how well people can understand it, obtain it, and fit it into their lives. Deployment is therefore part of the innovation process.

- *Launch timing*: The firm can exploit business cycles and seasons (consoles come out before Christmas) and make sure that production capacity and complements are ready.

  - *Cannibalization*: Usually the new generation is delayed so as not to reduce sales of the current one. In technology-driven industries it is often better to accept it, because otherwise competitors will create a technological gap.

- *Licensing and compatibility*: A balance is needed: enough openness to attract complements, enough protection to maintain quality and margins.

  - Firms that dominate the market usually prefer incompatibility, those at a disadvantage prefer compatibility with someone else's installed base.

  - *Backward compatibility*: The new product works with the complements of previous generations. Together with continuous innovation, it retains customers and closes the door to competitors.

- *Pricing*:

  - *Survival*: It covers variable costs and part of fixed costs. It is a short-term strategy.

  - *Maximizing current profits*: It may sacrifice future results.

  - *Market skimming*: High initial price. It signals an important innovation and recovers development costs, but attracts competitors and slows adoption.

  - *Penetration*: Very low or zero price, to win market share quickly. It is typical of industries with increasing returns.

  - *Razor and blades*: The base product is sold below cost and the profit comes from complements. It works only if the firm controls their compatibility.

  - *Timing of payment*: Free trial, subscription, leasing, or *freemium* (free base, paid extra features).

- *Distribution*:

  - *Direct selling*: More control over sales, price, and service.

  - *Intermediaries*: Manufacturers' representatives, wholesalers, and retailers split large quantities, transport, hold inventory, and assist customers. In some industries the Internet has favored *disintermediation*.

  - *How to speed it up*: Alliances with distributors, *bundling* with a product that is already widespread, sponsoring large customer groups, guarantees, and consignment.

- *Marketing*: The main methods are *advertising*, *promotions*, and *public relations*, including *viral marketing*. They differ in cost, reach, information content, and ability to target specific segments.

  - *By adopter category*: Innovators and early adopters look for advanced technologies and technical content. The early majority wants a complete, easy, and reliable product. For the last groups, reliability, simplicity, and cost matter.

  - *The chasm*: A drop in sales between early adopters and the early majority. The former are saturated, while the latter are not ready to buy yet.

  - *Influential people*: *Connectors* have a huge number of contacts, *mavens* collect and share information, *salespersons* are natural persuaders. They can start an information epidemic.

- *Influencing perceptions and expectations*: The market can be convinced of the product's future success through:

  - *Preannouncements and press releases*, which increase the perceived installed base.

  - The technological and commercial *reputation* of the firm.

  - *Credible commitments*, which are large investments that are hard to reverse.

#figure(
  image("asset/emoi-8.png", width: 50%),
  caption: [
    The chasm between early adopters and the early majority
  ],
)