SET NAMES utf8mb4;
SET SESSION sql_mode='STRICT_ALL_TABLES,NO_BACKSLASH_ESCAPES';
START TRANSACTION;
INSERT INTO modules VALUES ('m1',0,'C# & .NET','Language fundamentals, runtime, memory and concurrency','code','1-CSharp(1).docx');
INSERT INTO lessons VALUES ('m1-l1','m1',0,'Overview','<p>For a .NET Lead Developer interview, you should expect the interview to focus less on algorithms alone and more on technical leadership, system design, modern .NET development, cloud architecture, and mentoring. Their engineering interviews typically evaluate whether you can design scalable enterprise systems, write clean code, and lead a team.</p><p>Here&#x27;s what is most commonly asked.</p>','For a .NET Lead Developer interview, you should expect the interview to focus less on algorithms alone and more on technical leadership, system design, modern .NET development, cloud architecture, and mentoring. Their engineering interviews typically evaluate whether you can design scalable enterprise systems, write clean code, and lead a team.
Here''s what is most commonly asked.',2);
INSERT INTO lessons VALUES ('m1-l2','m1',1,'C# and .NET (Very High Probability)','<p>Expect questions like:</p><p>What are the differences between record, class, and struct?</p><p>Explain delegates, events, and expression trees.</p><p>What is covariance and contravariance?</p><p>Explain async/await internally.</p><p>When should you use ValueTask instead of Task?</p><p>Explain IEnumerable, IQueryable, and IAsyncEnumerable.</p><p>How does the .NET garbage collector work?</p><p>Explain memory leaks in managed code.</p><p>What happens when you forget to dispose an object?</p><p>What is Span&lt;T&gt;?</p><p>Explain boxing and unboxing.</p><p>How does dependency injection work internally?</p><p>Explain middleware execution order.</p><p>Difference between Minimal APIs and Controllers.</p><p>Example:</p><figure><img loading="lazy" src="./assets/e3fd5e24549b334e2c.png" alt="Example or diagram from the original study notes"></figure><p>Question:</p><p>What happens to this exception?</p><p>For a .NET Lead Developer interview, these are topics where interviewers often expect not only definitions but also an understanding of how they work internally and when to use them. Below is a detailed explanation of each.</p>','Expect questions like:
What are the differences between record, class, and struct?
Explain delegates, events, and expression trees.
What is covariance and contravariance?
Explain async/await internally.
When should you use ValueTask instead of Task?
Explain IEnumerable, IQueryable, and IAsyncEnumerable.
How does the .NET garbage collector work?
Explain memory leaks in managed code.
What happens when you forget to dispose an object?
What is Span<T>?
Explain boxing and unboxing.
How does dependency injection work internally?
Explain middleware execution order.
Difference between Minimal APIs and Controllers.
Example:
Question:
What happens to this exception?
For a .NET Lead Developer interview, these are topics where interviewers often expect not only definitions but also an understanding of how they work internally and when to use them. Below is a detailed explanation of each.',2);
INSERT INTO lessons VALUES ('m1-l3','m1',2,'1. Record vs Class vs Struct','<p>Class</p><p>A class is a reference type.</p><p>Stored on the managed heap.</p><p>Variables contain references.</p><p>Supports inheritance.</p><p>Good for objects with identity.</p><figure><img loading="lazy" src="./assets/d24745cd17442f85a4.png" alt="Example or diagram from the original study notes"></figure><p>Both variables reference the same object.</p><p>Struct</p><p>A struct is a value type.</p><p>Stored inline (stack or inside another object).</p><p>Copied by value.</p><p>No inheritance (except ValueType).</p><p>Best for small immutable objects.</p><figure><img loading="lazy" src="./assets/d5ca6fab31dde78018.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/c64221f5e9eaaddb1e.png" alt="Example or diagram from the original study notes"></figure><p>Copying creates a completely new instance.</p><p>Record</p><p>A record is intended for immutable data.</p><figure><img loading="lazy" src="./assets/14cbb98a8c4f4a20fd.png" alt="Example or diagram from the original study notes"></figure><p>Records compare by value, not by reference.</p><figure><img loading="lazy" src="./assets/84017a4407ccff39c3.png" alt="Example or diagram from the original study notes"></figure><p>Classes:</p><figure><img loading="lazy" src="./assets/3d6f053d1e33a84efd.png" alt="Example or diagram from the original study notes"></figure><p>unless Equals is overridden.</p><p>Records also support:</p><figure><img loading="lazy" src="./assets/29e814e15a5d8656a0.png" alt="Example or diagram from the original study notes"></figure><p>without modifying the original.</p><p>Interview answer</p><p>Use:</p><p>class → business entities with identity</p><p>record → DTOs, CQRS messages, immutable models</p><p>struct → small value objects (Point, Money, Guid)</p>','Class
A class is a reference type.
Stored on the managed heap.
Variables contain references.
Supports inheritance.
Good for objects with identity.
Both variables reference the same object.
Struct
A struct is a value type.
Stored inline (stack or inside another object).
Copied by value.
No inheritance (except ValueType).
Best for small immutable objects.
Copying creates a completely new instance.
Record
A record is intended for immutable data.
Records compare by value, not by reference.
Classes:
unless Equals is overridden.
Records also support:
without modifying the original.
Interview answer
Use:
class → business entities with identity
record → DTOs, CQRS messages, immutable models
struct → small value objects (Point, Money, Guid)',8);
INSERT INTO lessons VALUES ('m1-l4','m1',3,'2. Delegates, Events and Expression Trees','<p>Delegate</p><p>A delegate is a type-safe function pointer.</p><figure><img loading="lazy" src="./assets/202925e397e76bf065.png" alt="Example or diagram from the original study notes"></figure><p>Used extensively in LINQ.</p><p>Events</p><p>An event wraps a delegate but only allows subscription.</p><figure><img loading="lazy" src="./assets/db7e56fd760be66753.png" alt="Example or diagram from the original study notes"></figure><p>Subscribers:</p><figure><img loading="lazy" src="./assets/e2e8ff655b1bdaa58b.png" alt="Example or diagram from the original study notes"></figure><p>Publisher:</p><figure><img loading="lazy" src="./assets/948113ed3a13995ad6.png" alt="Example or diagram from the original study notes"></figure><p>Only the owner can raise the event.</p><p>Expression Trees</p><p>Instead of executing code, they represent code as data.</p><figure><img loading="lazy" src="./assets/d9ece66688d0076557.png" alt="Example or diagram from the original study notes"></figure><p>This creates a tree:</p><p>GreaterThan</p><figure><img loading="lazy" src="./assets/1b81b7fb43f794a459.png" alt="Example or diagram from the original study notes"></figure><p>Entity Framework converts this into SQL.</p><figure><img loading="lazy" src="./assets/4437348795fccebbee.png" alt="Example or diagram from the original study notes"></figure><p>becomes</p><figure><img loading="lazy" src="./assets/3f80bc93998656ec9a.png" alt="Example or diagram from the original study notes"></figure><p>because EF analyzes the expression tree.</p>','Delegate
A delegate is a type-safe function pointer.
Used extensively in LINQ.
Events
An event wraps a delegate but only allows subscription.
Subscribers:
Publisher:
Only the owner can raise the event.
Expression Trees
Instead of executing code, they represent code as data.
This creates a tree:
GreaterThan
Entity Framework converts this into SQL.
becomes
because EF analyzes the expression tree.',8);
INSERT INTO lessons VALUES ('m1-l5','m1',4,'3. Covariance and Contravariance','<p>These define assignment compatibility for generic types.</p><p>Covariance (out)</p><p>Allows assigning more derived types.</p><figure><img loading="lazy" src="./assets/944b9dcb0b5f09f38b.png" alt="Example or diagram from the original study notes"></figure><p>IEnumerable&lt;object&gt; objects = names;</p><p>Safe because we&#x27;re only reading.</p><p>Contravariance (in)</p><p>Allows assigning less derived types.</p><figure><img loading="lazy" src="./assets/2e13958a992c105cc0.png" alt="Example or diagram from the original study notes"></figure><p>Safe because a string is an object.</p><p>Interview summary:</p><p>out = return values</p><p>in = parameters</p>','These define assignment compatibility for generic types.
Covariance (out)
Allows assigning more derived types.
IEnumerable<object> objects = names;
Safe because we''re only reading.
Contravariance (in)
Allows assigning less derived types.
Safe because a string is an object.
Interview summary:
out = return values
in = parameters',2);
INSERT INTO lessons VALUES ('m1-l6','m1',5,'4. async/await Internally','<p>This is one of the favorite Lead Developer questions.</p><p>When you write:</p><figure><img loading="lazy" src="./assets/a313be389ecdbf459e.png" alt="Example or diagram from the original study notes"></figure><p>The compiler transforms it into a state machine.</p><p>Instead of:</p><figure><img loading="lazy" src="./assets/fb1c15d528eabfdc3f.png" alt="Example or diagram from the original study notes"></figure><p>It becomes something like:</p><figure><img loading="lazy" src="./assets/ed59c9513ad1f5fdf5.png" alt="Example or diagram from the original study notes"></figure><p>The method returns immediately.</p><p>When the awaited Task completes:</p><p>continuation is scheduled</p><p>execution resumes at the next state</p><p>No thread waits.</p><p>Example:</p><figure><img loading="lazy" src="./assets/c739b21cf53b00c405.png" alt="Example or diagram from the original study notes"></figure><p>No thread is blocked for five seconds.</p>','This is one of the favorite Lead Developer questions.
When you write:
The compiler transforms it into a state machine.
Instead of:
It becomes something like:
The method returns immediately.
When the awaited Task completes:
continuation is scheduled
execution resumes at the next state
No thread waits.
Example:
No thread is blocked for five seconds.',4);
INSERT INTO lessons VALUES ('m1-l7','m1',6,'5. ValueTask vs Task','<p>Task creates an object.</p><p>Every Task means allocation.</p><p>Suppose:</p><figure><img loading="lazy" src="./assets/57c814793c46cbea6b.png" alt="Example or diagram from the original study notes"></figure><p>This allocates.</p><p>If most calls complete synchronously:</p><figure><img loading="lazy" src="./assets/46ed2334c8cd5676a3.png" alt="Example or diagram from the original study notes"></figure><p>No allocation.</p><p>Use ValueTask only when:</p><p>synchronous completion is common</p><p>performance matters</p><p>high-frequency APIs</p><p>Otherwise use Task.</p>','Task creates an object.
Every Task means allocation.
Suppose:
This allocates.
If most calls complete synchronously:
No allocation.
Use ValueTask only when:
synchronous completion is common
performance matters
high-frequency APIs
Otherwise use Task.',2);
INSERT INTO lessons VALUES ('m1-l8','m1',7,'6. IEnumerable vs IQueryable vs IAsyncEnumerable','<p>IEnumerable</p><p>Runs in memory.</p><figure><img loading="lazy" src="./assets/bcd17e9e1fd325702a.png" alt="Example or diagram from the original study notes"></figure><p>LINQ executes inside .NET.</p><p>IQueryable</p><p>Builds an expression tree.</p><figure><img loading="lazy" src="./assets/7b10ddd8d4a2abc9f7.png" alt="Example or diagram from the original study notes"></figure><p>SQL generated:</p><figure><img loading="lazy" src="./assets/49d7da56389c4eb77e.png" alt="Example or diagram from the original study notes"></figure><p>Filtering happens in SQL Server.</p><p>IAsyncEnumerable</p><p>Streams data asynchronously.</p><figure><img loading="lazy" src="./assets/74b395f49609641ea4.png" alt="Example or diagram from the original study notes"></figure><p>Useful for:</p><p>millions of records</p><p>streaming APIs</p><p>SignalR</p><p>AI responses</p><p>No need to wait for the entire collection.</p><p>Interview table</p><div class="tablewrap"><table><tr><td>Type</td><td>Executes Where</td><td>Async</td></tr><tr><td>IEnumerable</td><td>Memory</td><td>No</td></tr><tr><td>IQueryable</td><td>Database</td><td>No</td></tr><tr><td>IAsyncEnumerable</td><td>Streaming</td><td>Yes</td></tr></table></div>','IEnumerable
Runs in memory.
LINQ executes inside .NET.
IQueryable
Builds an expression tree.
SQL generated:
Filtering happens in SQL Server.
IAsyncEnumerable
Streams data asynchronously.
Useful for:
millions of records
streaming APIs
SignalR
AI responses
No need to wait for the entire collection.
Interview table
Type | Executes Where | Async
IEnumerable | Memory | No
IQueryable | Database | No
IAsyncEnumerable | Streaming | Yes',4);
INSERT INTO lessons VALUES ('m1-l9','m1',8,'7. Garbage Collector','<p>.NET uses a generational GC.</p><p>Heap generations:</p><figure><img loading="lazy" src="./assets/ec9a05dd16ad9bf0a1.png" alt="Example or diagram from the original study notes"></figure><p>Objects start in Gen0.</p><p>If still alive:</p><figure><img loading="lazy" src="./assets/0bbfea5c3a5c65bd7a.png" alt="Example or diagram from the original study notes"></figure><p>Older objects are collected less frequently.</p><p>Collection steps:</p><p>Find roots</p><p>Mark reachable objects</p><p>Sweep unreachable ones</p><p>Compact memory</p>','.NET uses a generational GC.
Heap generations:
Objects start in Gen0.
If still alive:
Older objects are collected less frequently.
Collection steps:
Find roots
Mark reachable objects
Sweep unreachable ones
Compact memory',2);
INSERT INTO lessons VALUES ('m1-l10','m1',9,'8. Memory Leaks in Managed Code','<p>Managed doesn&#x27;t mean impossible.</p><p>Common leaks:</p><p>Event subscriptions</p><figure><img loading="lazy" src="./assets/861d52c3e9b60a2a14.png" alt="Example or diagram from the original study notes"></figure><p>Never removed:</p><figure><img loading="lazy" src="./assets/a0cac25cbc406900cc.png" alt="Example or diagram from the original study notes"></figure><p>Subscriber stays alive forever.</p><p>Static collections</p><figure><img loading="lazy" src="./assets/2b8b8ecaba4c409cea.png" alt="Example or diagram from the original study notes"></figure><p>Objects never collected.</p><p>Long-lived caches</p><p>Keeping references indefinitely prevents GC.</p><p>Timers</p><p>Timers referencing objects can keep them alive.</p>','Managed doesn''t mean impossible.
Common leaks:
Event subscriptions
Never removed:
Subscriber stays alive forever.
Static collections
Objects never collected.
Long-lived caches
Keeping references indefinitely prevents GC.
Timers
Timers referencing objects can keep them alive.',3);
INSERT INTO lessons VALUES ('m1-l11','m1',10,'9. Forgetting Dispose()','<p>Example:</p><figure><img loading="lazy" src="./assets/bed1b0b9269d1835e9.png" alt="Example or diagram from the original study notes"></figure><p>Without</p><figure><img loading="lazy" src="./assets/5f16c5941a1dce1886.png" alt="Example or diagram from the original study notes"></figure><p>Problems:</p><p>file handle stays open</p><p>SQL connections exhausted</p><p>sockets remain open</p><p>memory pressure increases</p><p>GC eventually releases unmanaged resources, but not immediately.</p><p>Preferred:</p><figure><img loading="lazy" src="./assets/ff2aeb93cc439302bd.png" alt="Example or diagram from the original study notes"></figure>','Example:
Without
Problems:
file handle stays open
SQL connections exhausted
sockets remain open
memory pressure increases
GC eventually releases unmanaged resources, but not immediately.
Preferred:',3);
INSERT INTO lessons VALUES ('m1-l12','m1',11,'10. Span','<p>Span&lt;T&gt; represents a contiguous region of memory without allocating.</p><p>Instead of</p><figure><img loading="lazy" src="./assets/8420388ebeb07bdd72.png" alt="Example or diagram from the original study notes"></figure><p>which allocates:</p><figure><img loading="lazy" src="./assets/328295645825d95f59.png" alt="Example or diagram from the original study notes"></figure><p>No allocation.</p><p>Useful for:</p><p>parsers</p><p>serializers</p><p>networking</p><p>high-performance APIs</p><p>Important:</p><p>Span is a ref struct, so it:</p><p>cannot be boxed</p><p>cannot be stored on the heap</p><p>cannot cross await boundaries</p>','Span<T> represents a contiguous region of memory without allocating.
Instead of
which allocates:
No allocation.
Useful for:
parsers
serializers
networking
high-performance APIs
Important:
Span is a ref struct, so it:
cannot be boxed
cannot be stored on the heap
cannot cross await boundaries',2);
INSERT INTO lessons VALUES ('m1-l13','m1',12,'11. Boxing and Unboxing','<p>Boxing:</p><figure><img loading="lazy" src="./assets/6fbe48a220b42fab65.png" alt="Example or diagram from the original study notes"></figure><p>The integer is copied into an object on the heap.</p><p>Unboxing:</p><figure><img loading="lazy" src="./assets/68d296075b271a5e98.png" alt="Example or diagram from the original study notes"></figure><p>Problems:</p><p>allocations</p><p>slower</p><p>GC pressure</p><p>Avoid boxing in performance-critical code, especially with collections.</p>','Boxing:
The integer is copied into an object on the heap.
Unboxing:
Problems:
allocations
slower
GC pressure
Avoid boxing in performance-critical code, especially with collections.',2);
INSERT INTO lessons VALUES ('m1-l14','m1',13,'12. Dependency Injection Internally','<p>ASP.NET Core builds a service collection.</p><figure><img loading="lazy" src="./assets/c9e102ac24411b499e.png" alt="Example or diagram from the original study notes"></figure><p>This creates a registration.</p><p>When a controller is requested:</p><figure><img loading="lazy" src="./assets/d4677f5d2a5bb5a7ef.png" alt="Example or diagram from the original study notes"></figure><p>Lifetimes:</p><p>Singleton</p><p>One instance for entire application.</p><p>Scoped</p><p>One instance per HTTP request.</p><p>Transient</p><p>New instance every injection.</p><p>The built-in container uses constructor injection and recursively resolves the dependency graph.</p>','ASP.NET Core builds a service collection.
This creates a registration.
When a controller is requested:
Lifetimes:
Singleton
One instance for entire application.
Scoped
One instance per HTTP request.
Transient
New instance every injection.
The built-in container uses constructor injection and recursively resolves the dependency graph.',2);
INSERT INTO lessons VALUES ('m1-l15','m1',14,'13. Middleware Execution Order','<p>Middleware forms a pipeline.</p><figure><img loading="lazy" src="./assets/f5c89f6065c9b8bfeb.png" alt="Example or diagram from the original study notes"></figure><p>Example:</p><figure><img loading="lazy" src="./assets/95962a91de79368c37.png" alt="Example or diagram from the original study notes"></figure><p>If reversed:</p><figure><img loading="lazy" src="./assets/11d7821f9bc7bca6be.png" alt="Example or diagram from the original study notes"></figure><p>Authorization runs before the user is authenticated, causing authorization to fail.</p><p>Each middleware can:</p><p>handle the request</p><p>modify it</p><p>stop the pipeline</p><p>call the next middleware</p><figure><img loading="lazy" src="./assets/8f2d4ec9e8eeb6210e.png" alt="Example or diagram from the original study notes"></figure><p>is what forwards execution to the next component.</p>','Middleware forms a pipeline.
Example:
If reversed:
Authorization runs before the user is authenticated, causing authorization to fail.
Each middleware can:
handle the request
modify it
stop the pipeline
call the next middleware
is what forwards execution to the next component.',4);
INSERT INTO lessons VALUES ('m1-l16','m1',15,'14. Minimal APIs vs Controllers','<p>Minimal APIs</p><figure><img loading="lazy" src="./assets/21a5fc4cf15e29c730.png" alt="Example or diagram from the original study notes"></figure><p>Advantages:</p><p>Less boilerplate</p><p>Faster startup</p><p>Great for microservices</p><p>Simple CRUD endpoints</p><p>Disadvantages:</p><p>Can become hard to organize in large projects</p><p>Fewer built-in MVC features</p><p>Controllers</p><figure><img loading="lazy" src="./assets/b22d5f22fab519e4f1.png" alt="Example or diagram from the original study notes"></figure><p>Advantages:</p><p>Better structure</p><p>Filters</p><p>Model binding</p><p>API versioning</p><p>Easier to maintain in large applications</p><p>When to choose each</p><p>Minimal APIs: lightweight services, microservices, prototypes, and simple REST APIs where minimal ceremony is preferred.</p><p>Controllers: enterprise applications, large teams, complex APIs, or when you need advanced MVC features such as filters, conventions, and extensive model validation.</p><p>Questions a Lead Developer Should Be Ready to Answer</p><p>For a senior or lead interview, expect follow-up questions such as:</p><p>Why is IQueryable generally preferable to IEnumerable when querying a database?</p><p>When would using ValueTask actually hurt performance instead of helping?</p><p>What common mistakes can lead to deadlocks with async/await?</p><p>How do Span&lt;T&gt; and Memory&lt;T&gt; differ, and why is Memory&lt;T&gt; allowed across await boundaries?</p><p>Why can managed applications still leak memory even though they have a garbage collector?</p><p>What are the trade-offs between Singleton, Scoped, and Transient lifetimes, and what issues can occur if they&#x27;re misused?</p><p>These follow-up questions are common because they test whether you understand the runtime behavior and design trade-offs, not just the language syntax.</p>','Minimal APIs
Advantages:
Less boilerplate
Faster startup
Great for microservices
Simple CRUD endpoints
Disadvantages:
Can become hard to organize in large projects
Fewer built-in MVC features
Controllers
Advantages:
Better structure
Filters
Model binding
API versioning
Easier to maintain in large applications
When to choose each
Minimal APIs: lightweight services, microservices, prototypes, and simple REST APIs where minimal ceremony is preferred.
Controllers: enterprise applications, large teams, complex APIs, or when you need advanced MVC features such as filters, conventions, and extensive model validation.
Questions a Lead Developer Should Be Ready to Answer
For a senior or lead interview, expect follow-up questions such as:
Why is IQueryable generally preferable to IEnumerable when querying a database?
When would using ValueTask actually hurt performance instead of helping?
What common mistakes can lead to deadlocks with async/await?
How do Span<T> and Memory<T> differ, and why is Memory<T> allowed across await boundaries?
Why can managed applications still leak memory even though they have a garbage collector?
What are the trade-offs between Singleton, Scoped, and Transient lifetimes, and what issues can occur if they''re misused?
These follow-up questions are common because they test whether you understand the runtime behavior and design trade-offs, not just the language syntax.',3);
INSERT INTO lessons VALUES ('m1-l17','m1',16,'Following Questions:','<p>These are exactly the kinds of follow-up questions you can expect in a Lead Developer interview. I&#x27;ll answer them the way I would in an interview, including the reasoning behind each answer.</p>','These are exactly the kinds of follow-up questions you can expect in a Lead Developer interview. I''ll answer them the way I would in an interview, including the reasoning behind each answer.',2);
INSERT INTO lessons VALUES ('m1-l18','m1',17,'1. Why is IQueryable generally preferable to IEnumerable when querying a database?','<p>Short Answer</p><p>IQueryable allows the database provider (such as Entity Framework Core) to translate the LINQ query into SQL so the filtering, sorting, and paging are performed by the database. IEnumerable executes the query first and then processes the results in memory.</p><p>Example</p><figure><img loading="lazy" src="./assets/ba0ff8e99c109653c0.png" alt="Example or diagram from the original study notes"></figure><p>Produces SQL similar to:</p><figure><img loading="lazy" src="./assets/001d47bace045b660a.png" alt="Example or diagram from the original study notes"></figure><p>Only adult users are returned.</p><p>Now compare:</p><figure><img loading="lazy" src="./assets/780d89e421d8ab94df.png" alt="Example or diagram from the original study notes"></figure><p>Entity Framework first executes:</p><figure><img loading="lazy" src="./assets/1042b4fd114d8dcb9b.png" alt="Example or diagram from the original study notes"></figure><p>Then .NET filters the results.</p><p>If the table contains 10 million rows, you&#x27;ve just loaded all 10 million into memory.</p><p>Performance Comparison</p><div class="tablewrap"><table><tr><td>IQueryable</td><td>IEnumerable</td></tr><tr><td>Executes in database</td><td>Executes in memory</td></tr><tr><td>Uses SQL indexes</td><td>Cannot use database indexes after materialization</td></tr><tr><td>Transfers only required rows</td><td>Transfers all rows first</td></tr><tr><td>Better scalability</td><td>Higher memory usage</td></tr></table></div><p>When should you use IEnumerable?</p><p>After you&#x27;ve intentionally materialized the data.</p><p>Example:</p><figure><img loading="lazy" src="./assets/fa9c3856cb6765eb54.png" alt="Example or diagram from the original study notes"></figure><p>Interview Tip</p><p>&quot;IQueryable should be used while building database queries because it enables deferred execution and SQL translation. IEnumerable is appropriate once the data has been materialized and further processing is purely in-memory.&quot;</p>','Short Answer
IQueryable allows the database provider (such as Entity Framework Core) to translate the LINQ query into SQL so the filtering, sorting, and paging are performed by the database. IEnumerable executes the query first and then processes the results in memory.
Example
Produces SQL similar to:
Only adult users are returned.
Now compare:
Entity Framework first executes:
Then .NET filters the results.
If the table contains 10 million rows, you''ve just loaded all 10 million into memory.
Performance Comparison
IQueryable | IEnumerable
Executes in database | Executes in memory
Uses SQL indexes | Cannot use database indexes after materialization
Transfers only required rows | Transfers all rows first
Better scalability | Higher memory usage
When should you use IEnumerable?
After you''ve intentionally materialized the data.
Example:
Interview Tip
"IQueryable should be used while building database queries because it enables deferred execution and SQL translation. IEnumerable is appropriate once the data has been materialized and further processing is purely in-memory."',6);
INSERT INTO lessons VALUES ('m1-l19','m1',18,'2. When would using ValueTask actually hurt performance?','<p>Many developers think ValueTask is always faster.</p><p>It isn&#x27;t.</p><p>Problem 1: Larger Struct</p><p>Task is a reference.</p><p>ValueTask is a struct.</p><p>Struct copies are larger.</p><p>If your operation almost always performs asynchronously, you&#x27;re paying extra overhead without gaining anything.</p><p>Problem 2: Multiple Awaits</p><p>This is invalid:</p><figure><img loading="lazy" src="./assets/3cf9f297ef00336fc7.png" alt="Example or diagram from the original study notes"></figure><p>A ValueTask should generally only be awaited once unless you first convert it to a Task.</p><p>Correct:</p><figure><img loading="lazy" src="./assets/d6787f239f0b3cca2d.png" alt="Example or diagram from the original study notes"></figure><p>Problem 3: More Complex API</p><p>Libraries like:</p><p>Task.WhenAll()</p><p>Task.WhenAny()</p><p>operate on Task, not ValueTask.</p><p>Often you&#x27;ll end up converting:</p><figure><img loading="lazy" src="./assets/9b34d259e6f26febe5.png" alt="Example or diagram from the original study notes"></figure><p>Now you&#x27;ve allocated a Task anyway.</p><p>Good Use Cases</p><p>High-performance libraries.</p><p>Examples:</p><p>Kestrel</p><p>System.IO.Pipelines</p><p>Memory caches</p><p>Socket APIs</p><p>Many requests complete synchronously.</p><p>Bad Use Cases</p><p>Typical Web API</p><figure><img loading="lazy" src="./assets/e957381e01b0a3f65c.png" alt="Example or diagram from the original study notes"></figure><p>No benefit.</p><p>Interview Answer</p><p>&quot;Use ValueTask only when synchronous completion is common and profiling shows Task allocations are a bottleneck. Otherwise, Task is simpler, less error-prone, and often the better choice.&quot;</p>','Many developers think ValueTask is always faster.
It isn''t.
Problem 1: Larger Struct
Task is a reference.
ValueTask is a struct.
Struct copies are larger.
If your operation almost always performs asynchronously, you''re paying extra overhead without gaining anything.
Problem 2: Multiple Awaits
This is invalid:
A ValueTask should generally only be awaited once unless you first convert it to a Task.
Correct:
Problem 3: More Complex API
Libraries like:
Task.WhenAll()
Task.WhenAny()
operate on Task, not ValueTask.
Often you''ll end up converting:
Now you''ve allocated a Task anyway.
Good Use Cases
High-performance libraries.
Examples:
Kestrel
System.IO.Pipelines
Memory caches
Socket APIs
Many requests complete synchronously.
Bad Use Cases
Typical Web API
No benefit.
Interview Answer
"Use ValueTask only when synchronous completion is common and profiling shows Task allocations are a bottleneck. Otherwise, Task is simpler, less error-prone, and often the better choice."',5);
INSERT INTO lessons VALUES ('m1-l20','m1',19,'3. What common mistakes can lead to deadlocks with async/await?','<p>Although ASP.NET Core no longer has the classic synchronization context that caused many deadlocks in older ASP.NET, there are still several pitfalls.</p><p>Mistake #1: Calling .Result</p><figure><img loading="lazy" src="./assets/0d4acfa6c134bdce80.png" alt="Example or diagram from the original study notes"></figure><p>Blocks the current thread.</p><p>If the async method needs that thread to continue, a deadlock can occur (especially in UI frameworks like WinForms or WPF, and classic ASP.NET).</p><p>Always do:</p><figure><img loading="lazy" src="./assets/53aeddff1fd1a00d82.png" alt="Example or diagram from the original study notes"></figure><p>Mistake #2: Calling Wait()</p><figure><img loading="lazy" src="./assets/a759f5bd55ded2eaff.png" alt="Example or diagram from the original study notes"></figure><p>Same issue.</p><p>Mistake #3: Blocking Inside Async Code</p><figure><img loading="lazy" src="./assets/9e133d55dd3fbba7d9.png" alt="Example or diagram from the original study notes"></figure><p>Sleeping blocks a thread.</p><p>Use:</p><figure><img loading="lazy" src="./assets/e3edcc8bb2404a31f7.png" alt="Example or diagram from the original study notes"></figure><p>Mistake #4: Mixing Locks with Await</p><p>Incorrect:</p><figure><img loading="lazy" src="./assets/c64f8d6a94bd8d1392.png" alt="Example or diagram from the original study notes"></figure><p>This doesn&#x27;t compile because await can&#x27;t be used inside a lock.</p><p>Developers sometimes replace it with synchronization that still blocks. The recommended alternative is an async-compatible primitive such as SemaphoreSlim.</p><p>Example:</p><figure><img loading="lazy" src="./assets/b5d223e2f33eb8ae87.png" alt="Example or diagram from the original study notes"></figure><p>Mistake #5: Fire-and-Forget</p><figure><img loading="lazy" src="./assets/44ef1b2b6b63037248.png" alt="Example or diagram from the original study notes"></figure><p>Problems:</p><p>Exceptions may go unobserved.</p><p>The operation may still be running after the HTTP request ends.</p><p>Cancellation isn&#x27;t propagated.</p><p>Always await unless you have a deliberate background-processing strategy.</p><p>Interview Answer</p><p>&quot;The most common mistakes are blocking on asynchronous code with .Result or .Wait(), forgetting to await tasks, blocking threads instead of using asynchronous APIs, and using fire-and-forget without proper exception handling or lifecycle management.&quot;</p>','Although ASP.NET Core no longer has the classic synchronization context that caused many deadlocks in older ASP.NET, there are still several pitfalls.
Mistake #1: Calling .Result
Blocks the current thread.
If the async method needs that thread to continue, a deadlock can occur (especially in UI frameworks like WinForms or WPF, and classic ASP.NET).
Always do:
Mistake #2: Calling Wait()
Same issue.
Mistake #3: Blocking Inside Async Code
Sleeping blocks a thread.
Use:
Mistake #4: Mixing Locks with Await
Incorrect:
This doesn''t compile because await can''t be used inside a lock.
Developers sometimes replace it with synchronization that still blocks. The recommended alternative is an async-compatible primitive such as SemaphoreSlim.
Example:
Mistake #5: Fire-and-Forget
Problems:
Exceptions may go unobserved.
The operation may still be running after the HTTP request ends.
Cancellation isn''t propagated.
Always await unless you have a deliberate background-processing strategy.
Interview Answer
"The most common mistakes are blocking on asynchronous code with .Result or .Wait(), forgetting to await tasks, blocking threads instead of using asynchronous APIs, and using fire-and-forget without proper exception handling or lifecycle management."',9);
INSERT INTO lessons VALUES ('m1-l21','m1',20,'4. How do Span and Memory differ?','<p>Both represent contiguous memory.</p><p>The difference is where they can exist.</p><p>Span</p><figure><img loading="lazy" src="./assets/f539bfc01ccd566128.png" alt="Example or diagram from the original study notes"></figure><p>Characteristics:</p><p>Stack only</p><p>Cannot live on heap</p><p>Cannot be stored in classes</p><p>Cannot cross await boundaries</p><p>Very fast.</p><p>Memory</p><figure><img loading="lazy" src="./assets/67ce46b665b646aa81.png" alt="Example or diagram from the original study notes"></figure><p>Characteristics:</p><p>Heap-safe</p><p>Can be stored</p><p>Can cross await</p><p>Can be passed around</p><p>Need a Span?</p><figure><img loading="lazy" src="./assets/a2208082592b0ef1ee.png" alt="Example or diagram from the original study notes"></figure><p>Why can&#x27;t Span cross await?</p><p>Consider:</p><figure><img loading="lazy" src="./assets/12e1c67b4adf09337a.png" alt="Example or diagram from the original study notes"></figure><p>The method pauses.</p><p>The stack frame disappears.</p><p>The span would point to invalid memory.</p><p>The compiler prevents this.</p><p>Interview Answer</p><p>&quot;Span is designed for fast, stack-only access to memory and can&#x27;t survive an await because it&#x27;s a ref struct. Memory is heap-safe and is intended for scenarios where the memory must outlive the current stack frame or be used across asynchronous boundaries.&quot;</p>','Both represent contiguous memory.
The difference is where they can exist.
Span
Characteristics:
Stack only
Cannot live on heap
Cannot be stored in classes
Cannot cross await boundaries
Very fast.
Memory
Characteristics:
Heap-safe
Can be stored
Can cross await
Can be passed around
Need a Span?
Why can''t Span cross await?
Consider:
The method pauses.
The stack frame disappears.
The span would point to invalid memory.
The compiler prevents this.
Interview Answer
"Span is designed for fast, stack-only access to memory and can''t survive an await because it''s a ref struct. Memory is heap-safe and is intended for scenarios where the memory must outlive the current stack frame or be used across asynchronous boundaries."',5);
INSERT INTO lessons VALUES ('m1-l22','m1',21,'5. Why can managed applications still leak memory?','<p>The GC only collects objects that are no longer reachable.</p><p>If something still references an object, it won&#x27;t be collected.</p><p>Static Collections</p><figure><img loading="lazy" src="./assets/30ebd9d5e14aa04c57.png" alt="Example or diagram from the original study notes"></figure><p>Every customer remains alive.</p><p>Events</p><figure><img loading="lazy" src="./assets/6f41ba9dcd72658ce7.png" alt="Example or diagram from the original study notes"></figure><p>Publisher references subscriber.</p><p>Subscriber cannot be collected until it unsubscribes or the publisher is collected.</p><p>Long-Lived Caches</p><figure><img loading="lazy" src="./assets/812419ab5572345a7d.png" alt="Example or diagram from the original study notes"></figure><p>Never cleared.</p><p>Memory grows forever.</p><p>Timers</p><figure><img loading="lazy" src="./assets/f6d24e991d34ab3ada.png" alt="Example or diagram from the original study notes"></figure><p>Timer callback references an object.</p><p>GC cannot collect it.</p><p>Dependency Injection</p><p>A common mistake:</p><figure><img loading="lazy" src="./assets/53d8ae1863909a5988.png" alt="Example or diagram from the original study notes"></figure><p>CustomerService stores:</p><figure><img loading="lazy" src="./assets/fb847b27b97d4c8f19.png" alt="Example or diagram from the original study notes"></figure><p>The list grows forever.</p><p>Interview Answer</p><p>&quot;Managed memory doesn&#x27;t eliminate leaks. As long as an object is reachable—for example through static fields, events, timers, caches, or long-lived singleton services—the garbage collector correctly considers it live and won&#x27;t reclaim it.&quot;</p>','The GC only collects objects that are no longer reachable.
If something still references an object, it won''t be collected.
Static Collections
Every customer remains alive.
Events
Publisher references subscriber.
Subscriber cannot be collected until it unsubscribes or the publisher is collected.
Long-Lived Caches
Never cleared.
Memory grows forever.
Timers
Timer callback references an object.
GC cannot collect it.
Dependency Injection
A common mistake:
CustomerService stores:
The list grows forever.
Interview Answer
"Managed memory doesn''t eliminate leaks. As long as an object is reachable—for example through static fields, events, timers, caches, or long-lived singleton services—the garbage collector correctly considers it live and won''t reclaim it."',7);
INSERT INTO lessons VALUES ('m1-l23','m1',22,'6. What are the trade-offs between Singleton, Scoped, and Transient lifetimes?','<p>This is one of the most common Lead Developer questions.</p><p>Singleton</p><p>One instance.</p><figure><img loading="lazy" src="./assets/39090b811727085b65.png" alt="Example or diagram from the original study notes"></figure><p>Advantages:</p><p>Fast</p><p>One allocation</p><p>Shared cache</p><p>Disadvantages:</p><p>Thread safety required</p><p>Lives entire application lifetime</p><p>Can retain large amounts of memory if it accumulates state</p><p>Good for:</p><p>Configuration</p><p>Logging</p><p>Stateless services</p><p>Caching (with appropriate eviction)</p><p>Scoped</p><p>One instance per HTTP request.</p><figure><img loading="lazy" src="./assets/f0f0e267241839fe92.png" alt="Example or diagram from the original study notes"></figure><p>Ideal for:</p><p>Entity Framework DbContext</p><p>Business services</p><p>Unit of Work</p><p>Each request gets a separate instance.</p><p>Transient</p><p>New instance every time.</p><figure><img loading="lazy" src="./assets/6c1d01ff3eba73d6f2.png" alt="Example or diagram from the original study notes"></figure><p>Advantages:</p><p>Stateless</p><p>No shared state</p><p>Disadvantages:</p><p>More allocations</p><p>Constructor executed repeatedly</p><p>Common Mistakes</p><p>Singleton depending on Scoped</p><figure><img loading="lazy" src="./assets/e92344616e2b9c3a96.png" alt="Example or diagram from the original study notes"></figure><p>The container rejects this because a singleton would capture a scoped dependency whose lifetime is shorter.</p><p>If a singleton needs occasional access to scoped services, create a scope when required using IServiceScopeFactory.</p><p>Stateful Singleton</p><figure><img loading="lazy" src="./assets/0346fb75c3d8c58462.png" alt="Example or diagram from the original study notes"></figure><p>Without eviction, memory grows indefinitely.</p><p>Transient DbContext</p><p>Creates multiple database contexts.</p><p>May break transactions.</p><p>Singleton DbContext</p><p>Very dangerous.</p><p>DbContext is not thread-safe.</p><p>Multiple requests share it.</p><p>Race conditions.</p><p>Incorrect tracking.</p><p>Connection problems.</p><p>Interview Answer</p><div class="tablewrap"><table><tr><td>Lifetime</td><td>Instances</td><td>Typical Use</td></tr><tr><td>Singleton</td><td>One per application</td><td>Configuration, logging, stateless shared services</td></tr><tr><td>Scoped</td><td>One per request</td><td>Business services, DbContext, Unit of Work</td></tr><tr><td>Transient</td><td>New every resolution</td><td>Lightweight, stateless helper services</td></tr></table></div><p>The key consideration is matching the service lifetime to the data it manages. A service should never depend on another service with a shorter lifetime, and stateful singletons require careful synchronization and memory management.</p><p>Lead-Level Bonus Question</p><p>Many interviewers finish with this scenario:</p><p>&quot;Why is injecting DbContext into a Singleton a problem?&quot;</p><p>A strong answer is:</p><p>&quot;DbContext is registered as a scoped service because it represents a unit of work for a single request and isn&#x27;t thread-safe. A singleton lives for the application&#x27;s lifetime, so injecting a scoped DbContext would either fail at startup or, if forced through an anti-pattern, could lead to shared state across requests, race conditions, stale tracked entities, and transaction issues. If a singleton occasionally needs database access, it should create a new scope using IServiceScopeFactory and resolve a fresh DbContext within that scope.&quot;</p><p>Since you&#x27;re interviewing for a .NET Lead Developer position, I&#x27;ll explain these topics at the level expected from someone with 10+ years of experience. The goal isn&#x27;t just to know what they are, but why they exist, how they&#x27;re implemented internally, and their performance implications. This is Part 1 (topics 1–5). The remaining topics are substantial enough that I&#x27;ll cover them in a follow-up.</p>','This is one of the most common Lead Developer questions.
Singleton
One instance.
Advantages:
Fast
One allocation
Shared cache
Disadvantages:
Thread safety required
Lives entire application lifetime
Can retain large amounts of memory if it accumulates state
Good for:
Configuration
Logging
Stateless services
Caching (with appropriate eviction)
Scoped
One instance per HTTP request.
Ideal for:
Entity Framework DbContext
Business services
Unit of Work
Each request gets a separate instance.
Transient
New instance every time.
Advantages:
Stateless
No shared state
Disadvantages:
More allocations
Constructor executed repeatedly
Common Mistakes
Singleton depending on Scoped
The container rejects this because a singleton would capture a scoped dependency whose lifetime is shorter.
If a singleton needs occasional access to scoped services, create a scope when required using IServiceScopeFactory.
Stateful Singleton
Without eviction, memory grows indefinitely.
Transient DbContext
Creates multiple database contexts.
May break transactions.
Singleton DbContext
Very dangerous.
DbContext is not thread-safe.
Multiple requests share it.
Race conditions.
Incorrect tracking.
Connection problems.
Interview Answer
Lifetime | Instances | Typical Use
Singleton | One per application | Configuration, logging, stateless shared services
Scoped | One per request | Business services, DbContext, Unit of Work
Transient | New every resolution | Lightweight, stateless helper services
The key consideration is matching the service lifetime to the data it manages. A service should never depend on another service with a shorter lifetime, and stateful singletons require careful synchronization and memory management.
Lead-Level Bonus Question
Many interviewers finish with this scenario:
"Why is injecting DbContext into a Singleton a problem?"
A strong answer is:
"DbContext is registered as a scoped service because it represents a unit of work for a single request and isn''t thread-safe. A singleton lives for the application''s lifetime, so injecting a scoped DbContext would either fail at startup or, if forced through an anti-pattern, could lead to shared state across requests, race conditions, stale tracked entities, and transaction issues. If a singleton occasionally needs database access, it should create a new scope using IServiceScopeFactory and resolve a fresh DbContext within that scope."
Since you''re interviewing for a .NET Lead Developer position, I''ll explain these topics at the level expected from someone with 10+ years of experience. The goal isn''t just to know what they are, but why they exist, how they''re implemented internally, and their performance implications. This is Part 1 (topics 1–5). The remaining topics are substantial enough that I''ll cover them in a follow-up.',7);
INSERT INTO lessons VALUES ('m1-l24','m1',23,'1. Record vs Class vs Struct — deeper dive','<p>This is much more than &quot;reference type vs value type.&quot; Interviewers want to know memory allocation, equality, copying semantics, performance, and use cases.</p><p>Class</p><p>A class is a reference type.</p><figure><img loading="lazy" src="./assets/8e394bcbf5e435d412.png" alt="Example or diagram from the original study notes"></figure><p>When you create one:</p><figure><img loading="lazy" src="./assets/216a51cfead3290225.png" alt="Example or diagram from the original study notes"></figure><p>What happens internally?</p><p>The CLR:</p><p>Calculates the object&#x27;s size.</p><p>Allocates memory on the managed heap.</p><p>Stores:</p><p>Object header</p><p>Method table pointer</p><p>Instance fields</p><p>Returns a reference to that memory.</p><p>Memory looks something like this:</p><figure><img loading="lazy" src="./assets/6d4338dbe11a74a23f.png" alt="Example or diagram from the original study notes"></figure><p>c does not contain the object.</p><p>It only contains a reference.</p><p>Assignment</p><figure><img loading="lazy" src="./assets/842f44e4929e45c5c3.png" alt="Example or diagram from the original study notes"></figure><p>Memory:</p><figure><img loading="lazy" src="./assets/8d7119e34034ce270a.png" alt="Example or diagram from the original study notes"></figure><p>Both variables reference the same object.</p><p>Changing one affects the other.</p><p>Equality</p><figure><img loading="lazy" src="./assets/db03f7933cbfb8d82a.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><p>False</p><p>Because classes compare references unless Equals() is overridden.</p><p>Advantages</p><p>Supports:</p><p>inheritance</p><p>polymorphism</p><p>interfaces</p><p>virtual methods</p><p>dependency injection</p><p>Disadvantages</p><p>Every allocation means:</p><p>heap allocation</p><p>GC work</p><p>reference indirection</p><p>Struct</p><p>A struct is a value type.</p><figure><img loading="lazy" src="./assets/d8664ae44561556e9e.png" alt="Example or diagram from the original study notes"></figure><p>Memory:</p><figure><img loading="lazy" src="./assets/c8e4a2b76b1dcda58a.png" alt="Example or diagram from the original study notes"></figure><p>No extra object allocation is required when it&#x27;s a local variable.</p><p>Assignment</p><figure><img loading="lazy" src="./assets/ad097b4659307ef2ce.png" alt="Example or diagram from the original study notes"></figure><p>Produces</p><figure><img loading="lazy" src="./assets/8cf79dd3188ec47949.png" alt="Example or diagram from the original study notes"></figure><p>Two completely independent copies.</p><p>Why are structs faster?</p><p>For very small objects:</p><p>no heap allocation</p><p>no garbage collection</p><p>better CPU cache locality</p><p>But...</p><p>Large structs are expensive.</p><figure><img loading="lazy" src="./assets/aa4925cd91d4e6db97.png" alt="Example or diagram from the original study notes"></figure><p>Every assignment copies every field.</p><p>Microsoft generally recommends:</p><p>Structs should usually be</p><p>immutable</p><p>under 16 bytes</p><p>represent a single value</p><p>Examples:</p><figure><img loading="lazy" src="./assets/0d17f687c81ae17228.png" alt="Example or diagram from the original study notes"></figure><p>Record</p><p>Records were introduced because business applications often care about value equality instead of identity.</p><p>Example:</p><figure><img loading="lazy" src="./assets/6697a54054427e04af.png" alt="Example or diagram from the original study notes"></figure><p>If two customers have identical values:</p><p>Should they be equal?</p><p>Usually yes.</p><p>Classes don&#x27;t do that.</p><p>Records do.</p><p>Example</p><figure><img loading="lazy" src="./assets/10bc14e59f78e7820c.png" alt="Example or diagram from the original study notes"></figure><p>Internally the compiler generates:</p><p>Equals()</p><p>GetHashCode()</p><p>ToString()</p><p>==</p><p>!=</p><p>Deconstruct()</p><p>Automatically.</p><figure><img loading="lazy" src="./assets/a89a012be5dc18b6c6.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/5c97189594fbe63f1d.png" alt="Example or diagram from the original study notes"></figure><p>with expression</p><figure><img loading="lazy" src="./assets/e574dad431337f8406.png" alt="Example or diagram from the original study notes"></figure><p>Internally</p><figure><img loading="lazy" src="./assets/8769974556654b2934.png" alt="Example or diagram from the original study notes"></figure><p>Original object stays unchanged.</p><p>Why are records useful?</p><p>Perfect for</p><p>CQRS Commands</p><p>Queries</p><p>DTOs</p><p>API requests</p><p>Responses</p><p>Event sourcing</p><p>Interview Summary</p><div class="tablewrap"><table><tr><td>Feature</td><td>Class</td><td>Struct</td><td>Record</td></tr><tr><td>Heap</td><td>Yes</td><td>Usually No</td><td>Yes</td></tr><tr><td>Reference</td><td>Yes</td><td>No</td><td>Yes</td></tr><tr><td>Equality</td><td>Reference</td><td>Value</td><td>Value</td></tr><tr><td>Mutable</td><td>Usually</td><td>Usually</td><td>Usually immutable</td></tr><tr><td>Inheritance</td><td>Yes</td><td>No</td><td>Yes</td></tr></table></div>','This is much more than "reference type vs value type." Interviewers want to know memory allocation, equality, copying semantics, performance, and use cases.
Class
A class is a reference type.
When you create one:
What happens internally?
The CLR:
Calculates the object''s size.
Allocates memory on the managed heap.
Stores:
Object header
Method table pointer
Instance fields
Returns a reference to that memory.
Memory looks something like this:
c does not contain the object.
It only contains a reference.
Assignment
Memory:
Both variables reference the same object.
Changing one affects the other.
Equality
Output
False
Because classes compare references unless Equals() is overridden.
Advantages
Supports:
inheritance
polymorphism
interfaces
virtual methods
dependency injection
Disadvantages
Every allocation means:
heap allocation
GC work
reference indirection
Struct
A struct is a value type.
Memory:
No extra object allocation is required when it''s a local variable.
Assignment
Produces
Two completely independent copies.
Why are structs faster?
For very small objects:
no heap allocation
no garbage collection
better CPU cache locality
But...
Large structs are expensive.
Every assignment copies every field.
Microsoft generally recommends:
Structs should usually be
immutable
under 16 bytes
represent a single value
Examples:
Record
Records were introduced because business applications often care about value equality instead of identity.
Example:
If two customers have identical values:
Should they be equal?
Usually yes.
Classes don''t do that.
Records do.
Example
Internally the compiler generates:
Equals()
GetHashCode()
ToString()
==
!=
Deconstruct()
Automatically.
Output
with expression
Internally
Original object stays unchanged.
Why are records useful?
Perfect for
CQRS Commands
Queries
DTOs
API requests
Responses
Event sourcing
Interview Summary
Feature | Class | Struct | Record
Heap | Yes | Usually No | Yes
Reference | Yes | No | Yes
Equality | Reference | Value | Value
Mutable | Usually | Usually | Usually immutable
Inheritance | Yes | No | Yes',20);
INSERT INTO lessons VALUES ('m1-l25','m1',24,'2. Delegates, Events and Expression Trees — deeper dive','<p>These are three completely different concepts.</p><p>Delegate</p><p>A delegate is a type-safe function pointer.</p><p>Imagine C:</p><figure><img loading="lazy" src="./assets/307c0691bff1734fe0.png" alt="Example or diagram from the original study notes"></figure><p>.NET made it type safe.</p><figure><img loading="lazy" src="./assets/cfec256b00aa77cd97.png" alt="Example or diagram from the original study notes"></figure><p>Now</p><figure><img loading="lazy" src="./assets/3e767223164c243e76.png" alt="Example or diagram from the original study notes"></figure><p>Internally</p><p>A delegate object contains:</p><figure><img loading="lazy" src="./assets/488c863a031f7283db.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/74e7f4883e1c14f670.png" alt="Example or diagram from the original study notes"></figure><p>Example</p><figure><img loading="lazy" src="./assets/221f0e14e43374279f.png" alt="Example or diagram from the original study notes"></figure><p>Invocation</p><figure><img loading="lazy" src="./assets/982b125bfb22cc3fc3.png" alt="Example or diagram from the original study notes"></figure><p>is actually</p><figure><img loading="lazy" src="./assets/a7fae4da05448f836e.png" alt="Example or diagram from the original study notes"></figure><p>Multicast Delegates</p><figure><img loading="lazy" src="./assets/1122c4e873dbc355be.png" alt="Example or diagram from the original study notes"></figure><p>Delegate internally stores</p><figure><img loading="lazy" src="./assets/4c0c2cd90812335ad4.png" alt="Example or diagram from the original study notes"></figure><p>Calling</p><figure><img loading="lazy" src="./assets/b78f38dd821c78b6b6.png" alt="Example or diagram from the original study notes"></figure><p>executes every method.</p><p>Events</p><p>Events are built on delegates.</p><p>Without events</p><figure><img loading="lazy" src="./assets/8b249c658df3b87e46.png" alt="Example or diagram from the original study notes"></figure><p>Anyone can do</p><figure><img loading="lazy" src="./assets/a5e23e952df46cb769.png" alt="Example or diagram from the original study notes"></figure><p>Very dangerous.</p><p>Events solve this.</p><figure><img loading="lazy" src="./assets/76a900438ea755d9b1.png" alt="Example or diagram from the original study notes"></figure><p>Now outside code can only</p><figure><img loading="lazy" src="./assets/798e8caaf4c72cac4c.png" alt="Example or diagram from the original study notes"></figure><p>Not invoke.</p><p>Only owner can raise event.</p><p>Internally</p><figure><img loading="lazy" src="./assets/afec5bc995f3c303f0.png" alt="Example or diagram from the original study notes"></figure><p>Expression Trees</p><p>Normal lambda</p><figure><img loading="lazy" src="./assets/7d40ac16778a29f715.png" alt="Example or diagram from the original study notes"></figure><p>becomes executable IL.</p><p>Expression Tree</p><figure><img loading="lazy" src="./assets/ee5e7f9513d95b3ce5.png" alt="Example or diagram from the original study notes"></figure><p>becomes</p><figure><img loading="lazy" src="./assets/93410487fe95c9dcc2.png" alt="Example or diagram from the original study notes"></figure><p>Nothing executes.</p><p>It&#x27;s data.</p><p>Why?</p><p>Entity Framework</p><figure><img loading="lazy" src="./assets/777d45992ccf830198.png" alt="Example or diagram from the original study notes"></figure><p>Needs SQL.</p><p>It cannot inspect IL.</p><p>Instead</p><figure><img loading="lazy" src="./assets/8546023c29995adfd2.png" alt="Example or diagram from the original study notes"></figure><p>Other uses</p><p>AutoMapper</p><p>Dynamic LINQ</p><p>Rule engines</p><p>GraphQL</p><p>OData</p>','These are three completely different concepts.
Delegate
A delegate is a type-safe function pointer.
Imagine C:
.NET made it type safe.
Now
Internally
A delegate object contains:
Example
Invocation
is actually
Multicast Delegates
Delegate internally stores
Calling
executes every method.
Events
Events are built on delegates.
Without events
Anyone can do
Very dangerous.
Events solve this.
Now outside code can only
Not invoke.
Only owner can raise event.
Internally
Expression Trees
Normal lambda
becomes executable IL.
Expression Tree
becomes
Nothing executes.
It''s data.
Why?
Entity Framework
Needs SQL.
It cannot inspect IL.
Instead
Other uses
AutoMapper
Dynamic LINQ
Rule engines
GraphQL
OData',22);
INSERT INTO lessons VALUES ('m1-l26','m1',25,'3. Covariance and Contravariance — deeper dive','<p>Most people memorize</p><figure><img loading="lazy" src="./assets/9ecf2ed2e55bbec725.png" alt="Example or diagram from the original study notes"></figure><p>Interviewers want WHY.</p><p>Suppose</p><figure><img loading="lazy" src="./assets/950501f77f290ab036.png" alt="Example or diagram from the original study notes"></figure><p>Dog IS an Animal.</p><p>Covariance</p><p>Reading only.</p><figure><img loading="lazy" src="./assets/ce1a25946c09e76c1e.png" alt="Example or diagram from the original study notes"></figure><p>Safe.</p><p>Because every Dog is an Animal.</p><p>Imagine</p><figure><img loading="lazy" src="./assets/09cc4437590ce72e45.png" alt="Example or diagram from the original study notes"></figure><p>Reading them as Animals</p><p>Perfectly safe.</p><p>Why only reading?</p><p>If writing were allowed</p><figure><img loading="lazy" src="./assets/438ef60f3c8620059c.png" alt="Example or diagram from the original study notes"></figure><p>Oops.</p><p>Now Dog collection contains Cat.</p><p>Impossible.</p><p>Therefore covariance only allows output.</p><p>Contravariance</p><p>Consumers.</p><figure><img loading="lazy" src="./assets/da2f10ee286836e00a.png" alt="Example or diagram from the original study notes"></figure><p>Can consume</p><figure><img loading="lazy" src="./assets/9c39aa861a0ab8242f.png" alt="Example or diagram from the original study notes"></figure><p>Because Dog IS Animal.</p><p>Think</p><figure><img loading="lazy" src="./assets/cd384a580bd9087407.png" alt="Example or diagram from the original study notes"></figure><p>Can feed</p><figure><img loading="lazy" src="./assets/7947aaf32e3859c989.png" alt="Example or diagram from the original study notes"></figure><p>Therefore</p><figure><img loading="lazy" src="./assets/38bf86a8bd316bc77a.png" alt="Example or diagram from the original study notes"></figure><p>Safe.</p><p>Rule</p><figure><img loading="lazy" src="./assets/b0becceef8ac5f7e66.png" alt="Example or diagram from the original study notes"></figure>','Most people memorize
Interviewers want WHY.
Suppose
Dog IS an Animal.
Covariance
Reading only.
Safe.
Because every Dog is an Animal.
Imagine
Reading them as Animals
Perfectly safe.
Why only reading?
If writing were allowed
Oops.
Now Dog collection contains Cat.
Impossible.
Therefore covariance only allows output.
Contravariance
Consumers.
Can consume
Because Dog IS Animal.
Think
Can feed
Therefore
Safe.
Rule',11);
INSERT INTO lessons VALUES ('m1-l27','m1',26,'4. async/await Internally — deeper dive','<p>This is one of the hardest interview questions.</p><p>People think</p><figure><img loading="lazy" src="./assets/434ae030a66f5e990a.png" alt="Example or diagram from the original study notes"></figure><p>creates threads.</p><p>It doesn&#x27;t.</p><p>Suppose</p><figure><img loading="lazy" src="./assets/df91beead6baaad51a.png" alt="Example or diagram from the original study notes"></figure><p>Compiler transforms this.</p><p>Not runtime.</p><p>Compiler.</p><p>Original</p><figure><img loading="lazy" src="./assets/322e596d277df71b0b.png" alt="Example or diagram from the original study notes"></figure><p>Compiler generates something similar to:</p><figure><img loading="lazy" src="./assets/b667194f1c161ca5a3.png" alt="Example or diagram from the original study notes"></figure><p>States</p><figure><img loading="lazy" src="./assets/50f8bfa10d3a199f7d.png" alt="Example or diagram from the original study notes"></figure><p>Nothing blocks.</p><p>The thread returns to thread pool.</p><p>Continuations</p><p>When task completes</p><figure><img loading="lazy" src="./assets/46c627b3cd480d48c8.png" alt="Example or diagram from the original study notes"></figure><p>Thread Pool</p><p>Often</p><figure><img loading="lazy" src="./assets/053054ad66264d876c.png" alt="Example or diagram from the original study notes"></figure><p>Same thread?</p><p>Not guaranteed.</p><p>Why async?</p><p>Instead of</p><figure><img loading="lazy" src="./assets/59e62c2e23d18670f2.png" alt="Example or diagram from the original study notes"></figure><p>You get</p><figure><img loading="lazy" src="./assets/96800e262e5b3fa30a.png" alt="Example or diagram from the original study notes"></figure><p>Huge scalability improvement.</p>','This is one of the hardest interview questions.
People think
creates threads.
It doesn''t.
Suppose
Compiler transforms this.
Not runtime.
Compiler.
Original
Compiler generates something similar to:
States
Nothing blocks.
The thread returns to thread pool.
Continuations
When task completes
Thread Pool
Often
Same thread?
Not guaranteed.
Why async?
Instead of
You get
Huge scalability improvement.',9);
INSERT INTO lessons VALUES ('m1-l28','m1',27,'5. ValueTask vs Task — deeper dive','<p>People misuse ValueTask constantly.</p><p>Task</p><p>Every async method returns</p><figure><img loading="lazy" src="./assets/ed613ae3a8ff8e47ac.png" alt="Example or diagram from the original study notes"></figure><p>Allocation.</p><p>Memory.</p><p>GC.</p><p>Suppose</p><figure><img loading="lazy" src="./assets/f8c422ab386fa5556b.png" alt="Example or diagram from the original study notes"></figure><p>Still Task allocation (although the runtime may cache some completed tasks for common results).</p><p>ValueTask</p><p>Can represent either:</p><figure><img loading="lazy" src="./assets/a8f4ecaa79a1726d88.png" alt="Example or diagram from the original study notes"></figure><p>Internally</p><figure><img loading="lazy" src="./assets/2bba9010ca6c3f091f.png" alt="Example or diagram from the original study notes"></figure><p>If operation completed immediately</p><figure><img loading="lazy" src="./assets/319fc9d847bc7ae212.png" alt="Example or diagram from the original study notes"></figure><p>Example</p><p>Memory Cache</p><figure><img loading="lazy" src="./assets/d35861267c3a59c4f1.png" alt="Example or diagram from the original study notes"></figure><p>Cache Miss</p><figure><img loading="lazy" src="./assets/e0443334789e9f795e.png" alt="Example or diagram from the original study notes"></figure><p>When is it useful?</p><p>Socket APIs</p><p>Pipelines</p><p>Kestrel</p><p>Memory cache</p><p>Channels</p><p>Very hot paths.</p><p>Why not everywhere?</p><p>Because</p><p>harder API</p><p>can only await once (unless converted to Task)</p><p>larger struct copies</p><p>easier to misuse</p><p>Microsoft itself says:</p><figure><img loading="lazy" src="./assets/51dcc749ab51703fd7.png" alt="Example or diagram from the original study notes"></figure><p>Interview Answer</p><p>&quot;I use Task by default because it&#x27;s simpler and integrates well with the async ecosystem. I consider ValueTask only after profiling shows that task allocations are a measurable bottleneck and the operation frequently completes synchronously.&quot;</p><p>These first five topics are among the most frequently discussed in senior .NET interviews because they test your understanding of the CLR, memory model, compiler transformations, and runtime behavior—not just language syntax.</p><p>The remaining topics—IEnumerable vs. IQueryable, the Garbage Collector, managed memory leaks, Span&lt;T&gt;, boxing/unboxing, dependency injection internals, middleware execution, and Minimal APIs vs. Controllers—are equally deep and deserve the same level of detail.</p><p>These remaining topics are the ones that often separate a Senior Developer from a Lead Developer because they require understanding of the CLR, ASP.NET Core internals, and performance optimization.</p>','People misuse ValueTask constantly.
Task
Every async method returns
Allocation.
Memory.
GC.
Suppose
Still Task allocation (although the runtime may cache some completed tasks for common results).
ValueTask
Can represent either:
Internally
If operation completed immediately
Example
Memory Cache
Cache Miss
When is it useful?
Socket APIs
Pipelines
Kestrel
Memory cache
Channels
Very hot paths.
Why not everywhere?
Because
harder API
can only await once (unless converted to Task)
larger struct copies
easier to misuse
Microsoft itself says:
Interview Answer
"I use Task by default because it''s simpler and integrates well with the async ecosystem. I consider ValueTask only after profiling shows that task allocations are a measurable bottleneck and the operation frequently completes synchronously."
These first five topics are among the most frequently discussed in senior .NET interviews because they test your understanding of the CLR, memory model, compiler transformations, and runtime behavior—not just language syntax.
The remaining topics—IEnumerable vs. IQueryable, the Garbage Collector, managed memory leaks, Span<T>, boxing/unboxing, dependency injection internals, middleware execution, and Minimal APIs vs. Controllers—are equally deep and deserve the same level of detail.
These remaining topics are the ones that often separate a Senior Developer from a Lead Developer because they require understanding of the CLR, ASP.NET Core internals, and performance optimization.',9);
INSERT INTO lessons VALUES ('m1-l29','m1',28,'6. IEnumerable vs IQueryable vs IAsyncEnumerable — deeper dive','<p>This is one of the most common Entity Framework interview questions.</p><p>The interviewer is really asking:</p><p>&quot;Where is the code executed?&quot;</p><p>IEnumerable</p><p>IEnumerable&lt;T&gt; means:</p><p>&quot;I already have the data. Iterate over it.&quot;</p><p>Example:</p><figure><img loading="lazy" src="./assets/74796dc8f8742577b8.png" alt="Example or diagram from the original study notes"></figure><p>Everything happens in memory.</p><p>Execution flow:</p><figure><img loading="lazy" src="./assets/e1fea846dbc7039426.png" alt="Example or diagram from the original study notes"></figure><p>Deferred Execution</p><p>Even with IEnumerable, LINQ is lazy.</p><figure><img loading="lazy" src="./assets/b65567b6dcca164afd.png" alt="Example or diagram from the original study notes"></figure><p>Nothing executes.</p><p>Only when:</p><figure><img loading="lazy" src="./assets/1f653c2162857f8db8.png" alt="Example or diagram from the original study notes"></figure><p>or</p><figure><img loading="lazy" src="./assets/3a509c09398667958b.png" alt="Example or diagram from the original study notes"></figure><p>Example</p><figure><img loading="lazy" src="./assets/9dac7c0a217f18e1e0.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/3f20d89a516ded1ba4.png" alt="Example or diagram from the original study notes"></figure><p>Because execution is deferred.</p><p>IQueryable</p><p>This changes everything.</p><p>Instead of storing data...</p><p>it stores an Expression Tree.</p><figure><img loading="lazy" src="./assets/29246da5d7e41c3719.png" alt="Example or diagram from the original study notes"></figure><p>When you write</p><figure><img loading="lazy" src="./assets/b91d7a72ed226acb51.png" alt="Example or diagram from the original study notes"></figure><p>Entity Framework builds this tree:</p><figure><img loading="lazy" src="./assets/24ad1bb8a74fe338a3.png" alt="Example or diagram from the original study notes"></figure><p>Nothing executes.</p><p>Later</p><figure><img loading="lazy" src="./assets/ba154e5ac49736cdd9.png" alt="Example or diagram from the original study notes"></figure><p>Entity Framework does</p><figure><img loading="lazy" src="./assets/fc56df55398c7e7b1f.png" alt="Example or diagram from the original study notes"></figure><p>Generated SQL</p><figure><img loading="lazy" src="./assets/b0f41e0467afb614a9.png" alt="Example or diagram from the original study notes"></figure><p>Why is this important?</p><p>Suppose your table has</p><figure><img loading="lazy" src="./assets/fc9e43faec8dab8b3a.png" alt="Example or diagram from the original study notes"></figure><p>Bad</p><figure><img loading="lazy" src="./assets/94986e0f17651eecea.png" alt="Example or diagram from the original study notes"></figure><p>This loads every record.</p><p>Good</p><figure><img loading="lazy" src="./assets/7f9372d5b0ff0337d3.png" alt="Example or diagram from the original study notes"></figure><p>Only adults are retrieved.</p><p>Huge difference.</p><p>IQueryable isn&#x27;t always better</p><p>Sometimes developers do</p><figure><img loading="lazy" src="./assets/1bf8178adc56cc42dc.png" alt="Example or diagram from the original study notes"></figure><p>Why?</p><p>To execute custom C# code that SQL can&#x27;t translate.</p><p>IAsyncEnumerable</p><p>Introduced for streaming.</p><p>Instead of</p><figure><img loading="lazy" src="./assets/7061339d84180c2c42.png" alt="Example or diagram from the original study notes"></figure><p>You get</p><figure><img loading="lazy" src="./assets/0354ffe82411c3940a.png" alt="Example or diagram from the original study notes"></figure><p>Example</p><figure><img loading="lazy" src="./assets/7eb5ebec2c07a9f15f.png" alt="Example or diagram from the original study notes"></figure><p>Useful for</p><p>millions of rows</p><p>streaming APIs</p><p>AI responses</p><p>SignalR</p><p>file processing</p><p>Comparison</p><div class="tablewrap"><table><tr><td>Feature</td><td>IEnumerable</td><td>IQueryable</td><td>IAsyncEnumerable</td></tr><tr><td>Executes</td><td>Memory</td><td>Database</td><td>Streaming</td></tr><tr><td>Deferred</td><td>Yes</td><td>Yes</td><td>Yes</td></tr><tr><td>Async</td><td>No</td><td>Provider methods like ToListAsync()</td><td>Yes</td></tr><tr><td>Uses SQL</td><td>No</td><td>Yes</td><td>No (streams results after query execution)</td></tr></table></div>','This is one of the most common Entity Framework interview questions.
The interviewer is really asking:
"Where is the code executed?"
IEnumerable
IEnumerable<T> means:
"I already have the data. Iterate over it."
Example:
Everything happens in memory.
Execution flow:
Deferred Execution
Even with IEnumerable, LINQ is lazy.
Nothing executes.
Only when:
or
Example
Output
Because execution is deferred.
IQueryable
This changes everything.
Instead of storing data...
it stores an Expression Tree.
When you write
Entity Framework builds this tree:
Nothing executes.
Later
Entity Framework does
Generated SQL
Why is this important?
Suppose your table has
Bad
This loads every record.
Good
Only adults are retrieved.
Huge difference.
IQueryable isn''t always better
Sometimes developers do
Why?
To execute custom C# code that SQL can''t translate.
IAsyncEnumerable
Introduced for streaming.
Instead of
You get
Example
Useful for
millions of rows
streaming APIs
AI responses
SignalR
file processing
Comparison
Feature | IEnumerable | IQueryable | IAsyncEnumerable
Executes | Memory | Database | Streaming
Deferred | Yes | Yes | Yes
Async | No | Provider methods like ToListAsync() | Yes
Uses SQL | No | Yes | No (streams results after query execution)',21);
INSERT INTO lessons VALUES ('m1-l30','m1',29,'7. Garbage Collector — deeper dive','<p>Interviewers often ask:</p><p>&quot;Explain the GC from the CLR&#x27;s perspective.&quot;</p><p>Why Garbage Collection Exists</p><p>Languages like C++</p><figure><img loading="lazy" src="./assets/2abbf5eefe1da5153d.png" alt="Example or diagram from the original study notes"></figure><p>Forget to free memory?</p><p>Memory leak.</p><p>Free twice?</p><p>Crash.</p><p>.NET automates memory management.</p><p>Managed Heap</p><p>Every object created with</p><figure><img loading="lazy" src="./assets/ad78d405ff23b6c50d.png" alt="Example or diagram from the original study notes"></figure><p>goes here</p><figure><img loading="lazy" src="./assets/af226c99c71c4feb2a.png" alt="Example or diagram from the original study notes"></figure><p>Generations</p><p>The GC uses a generational algorithm.</p><figure><img loading="lazy" src="./assets/2ce9200d28f0359f8a.png" alt="Example or diagram from the original study notes"></figure><p>Why?</p><p>Because</p><p>Most objects die young.</p><p>Example</p><figure><img loading="lazy" src="./assets/5f982752a083742ae2.png" alt="Example or diagram from the original study notes"></figure><p>Almost all disappear immediately.</p><p>No need to inspect Gen2.</p><p>Generation 0</p><p>Very fast.</p><p>Collects temporary objects.</p><p>Example</p><figure><img loading="lazy" src="./assets/e25bfc3e3ee6dff1fc.png" alt="Example or diagram from the original study notes"></figure><p>Generation 1</p><p>Objects surviving Gen0 move here.</p><p>Generation 2</p><p>Long-lived objects.</p><p>Example</p><figure><img loading="lazy" src="./assets/7a0822bc091eab7867.png" alt="Example or diagram from the original study notes"></figure><p>Collected much less frequently because it&#x27;s more expensive.</p><p>Large Object Heap (LOH)</p><p>Objects larger than approximately 85 KB go to a separate heap.</p><p>Example</p><figure><img loading="lazy" src="./assets/8d1b770e32d43e6e2f.png" alt="Example or diagram from the original study notes"></figure><p>LOH</p><figure><img loading="lazy" src="./assets/5db4c0fba0dcbad5a5.png" alt="Example or diagram from the original study notes"></figure><p>Large objects are expensive to move, so historically the LOH wasn&#x27;t compacted during normal collections. Modern .NET versions can compact it when configured or during specific full collections.</p><p>Collection Steps</p><figure><img loading="lazy" src="./assets/687d1a1b4507df7281.png" alt="Example or diagram from the original study notes"></figure><p>Step 1</p><p>Find roots</p><p>Roots include</p><p>Stack variables</p><p>Static fields</p><p>CPU registers</p><p>GC Handles</p><p>Step 2</p><p>Mark</p><p>Everything reachable</p><p>Marked Alive</p><p>Step 3</p><p>Sweep</p><p>Everything else</p><p>Dead</p><p>Memory reclaimed.</p><p>Step 4</p><p>Compact</p><p>Move remaining objects together.</p><p>Removes fragmentation.</p><p>Finalizers</p><p>If a class has</p><figure><img loading="lazy" src="./assets/380083e559b7eda736.png" alt="Example or diagram from the original study notes"></figure><p>It cannot be collected immediately.</p><p>Flow</p><figure><img loading="lazy" src="./assets/af25f791c625ae5952.png" alt="Example or diagram from the original study notes"></figure><p>Finalizers delay reclamation and add overhead, so implement them only when you own unmanaged resources.</p>','Interviewers often ask:
"Explain the GC from the CLR''s perspective."
Why Garbage Collection Exists
Languages like C++
Forget to free memory?
Memory leak.
Free twice?
Crash.
.NET automates memory management.
Managed Heap
Every object created with
goes here
Generations
The GC uses a generational algorithm.
Why?
Because
Most objects die young.
Example
Almost all disappear immediately.
No need to inspect Gen2.
Generation 0
Very fast.
Collects temporary objects.
Example
Generation 1
Objects surviving Gen0 move here.
Generation 2
Long-lived objects.
Example
Collected much less frequently because it''s more expensive.
Large Object Heap (LOH)
Objects larger than approximately 85 KB go to a separate heap.
Example
LOH
Large objects are expensive to move, so historically the LOH wasn''t compacted during normal collections. Modern .NET versions can compact it when configured or during specific full collections.
Collection Steps
Step 1
Find roots
Roots include
Stack variables
Static fields
CPU registers
GC Handles
Step 2
Mark
Everything reachable
Marked Alive
Step 3
Sweep
Everything else
Dead
Memory reclaimed.
Step 4
Compact
Move remaining objects together.
Removes fragmentation.
Finalizers
If a class has
It cannot be collected immediately.
Flow
Finalizers delay reclamation and add overhead, so implement them only when you own unmanaged resources.',13);
INSERT INTO lessons VALUES ('m1-l31','m1',30,'8. Memory Leaks in Managed Code — deeper dive','<p>Common misconception</p><figure><img loading="lazy" src="./assets/55a2a407412d27c6c1.png" alt="Example or diagram from the original study notes"></figure><p>Wrong.</p><p>Leaks happen whenever objects remain reachable unintentionally.</p><p>Events</p><p>Publisher</p><p>↓</p><p>Subscriber</p><p>Reference</p><p>Subscriber never dies.</p><p>Bad</p><figure><img loading="lazy" src="./assets/20b85b0c109f669209.png" alt="Example or diagram from the original study notes"></figure><p>Forgot</p><figure><img loading="lazy" src="./assets/6b2d2331ae90222db6.png" alt="Example or diagram from the original study notes"></figure><p>Leak.</p><p>Static Variables</p><figure><img loading="lazy" src="./assets/1449932a4e7256b4fd.png" alt="Example or diagram from the original study notes"></figure><p>Never collected.</p><p>Singleton Caches</p><figure><img loading="lazy" src="./assets/375987fc18244c6010.png" alt="Example or diagram from the original study notes"></figure><p>Keeps growing.</p><p>Eventually</p><figure><img loading="lazy" src="./assets/e4d2bf211b420c040b.png" alt="Example or diagram from the original study notes"></figure><p>Application slows.</p><p>Timers</p><p>Timer callback references object.</p><p>Object remains alive.</p><p>Closures</p><p>Example</p><figure><img loading="lazy" src="./assets/b72af7cdf15f43150b.png" alt="Example or diagram from the original study notes"></figure><p>The lambda captures the array, so it stays alive as long as the delegate does.</p><p>Diagnosing</p><p>Common tools</p><p>Visual Studio Memory Profiler</p><p>dotnet-counters</p><p>dotnet-trace</p><p>dotnet-gcdump</p><p>PerfView</p>','Common misconception
Wrong.
Leaks happen whenever objects remain reachable unintentionally.
Events
Publisher
↓
Subscriber
Reference
Subscriber never dies.
Bad
Forgot
Leak.
Static Variables
Never collected.
Singleton Caches
Keeps growing.
Eventually
Application slows.
Timers
Timer callback references object.
Object remains alive.
Closures
Example
The lambda captures the array, so it stays alive as long as the delegate does.
Diagnosing
Common tools
Visual Studio Memory Profiler
dotnet-counters
dotnet-trace
dotnet-gcdump
PerfView',7);
INSERT INTO lessons VALUES ('m1-l32','m1',31,'9. Forgetting Dispose() — deeper dive','<p>The GC manages memory.</p><p>It does not manage OS resources promptly.</p><p>Example</p><figure><img loading="lazy" src="./assets/6aada5ce9e5cf8679d.png" alt="Example or diagram from the original study notes"></figure><p>Uses</p><figure><img loading="lazy" src="./assets/6205b6dab52ab6a332.png" alt="Example or diagram from the original study notes"></figure><p>GC knows memory.</p><p>Windows owns file handle.</p><p>Example</p><figure><img loading="lazy" src="./assets/cde6bcaa957ea8d869.png" alt="Example or diagram from the original study notes"></figure><p>Forget</p><figure><img loading="lazy" src="./assets/4863d4a72a3770de09.png" alt="Example or diagram from the original study notes"></figure><p>Problems</p><figure><img loading="lazy" src="./assets/27cddfcac2d604bbe3.png" alt="Example or diagram from the original study notes"></figure><p>Eventually</p><figure><img loading="lazy" src="./assets/2f03a25b5e243ee697.png" alt="Example or diagram from the original study notes"></figure><p>IDisposable Pattern</p><p>Dispose</p><p>↓</p><p>Release unmanaged resources</p><p>↓</p><p>Suppress finalizer</p><p>Example</p><figure><img loading="lazy" src="./assets/dae6a9fc56156efaf5.png" alt="Example or diagram from the original study notes"></figure><p>Compiler transforms it roughly into</p><figure><img loading="lazy" src="./assets/76a62feab4e433b568.png" alt="Example or diagram from the original study notes"></figure><p>IAsyncDisposable</p><p>For asynchronous cleanup</p><figure><img loading="lazy" src="./assets/489ff16e23e21ef81a.png" alt="Example or diagram from the original study notes"></figure><p>Calls</p><figure><img loading="lazy" src="./assets/cd02ef33d46c962bff.png" alt="Example or diagram from the original study notes"></figure><p>Useful when cleanup itself requires asynchronous I/O.</p>','The GC manages memory.
It does not manage OS resources promptly.
Example
Uses
GC knows memory.
Windows owns file handle.
Example
Forget
Problems
Eventually
IDisposable Pattern
Dispose
↓
Release unmanaged resources
↓
Suppress finalizer
Example
Compiler transforms it roughly into
IAsyncDisposable
For asynchronous cleanup
Calls
Useful when cleanup itself requires asynchronous I/O.',10);
INSERT INTO lessons VALUES ('m1-l33','m1',32,'10. Span — deeper dive','<p>Probably the most difficult modern C# topic.</p><p>Normally</p><figure><img loading="lazy" src="./assets/ff292a733dbd7a8352.png" alt="Example or diagram from the original study notes"></figure><p>Creates</p><figure><img loading="lazy" src="./assets/64e4464da987701398.png" alt="Example or diagram from the original study notes"></figure><p>Span&lt;T&gt;</p><p>Creates</p><figure><img loading="lazy" src="./assets/a7588513ef15bc15bb.png" alt="Example or diagram from the original study notes"></figure><p>Example</p><figure><img loading="lazy" src="./assets/973daeedfecce96047.png" alt="Example or diagram from the original study notes"></figure><p>Memory</p><figure><img loading="lazy" src="./assets/4823e1596e5804145a.png" alt="Example or diagram from the original study notes"></figure><p>No copy.</p><p>Why so fast?</p><p>It references existing memory.</p><p>No</p><p>allocation</p><p>copying</p><p>GC pressure</p><p>ref struct</p><p>Span is</p><figure><img loading="lazy" src="./assets/d997879e74a957b8d7.png" alt="Example or diagram from the original study notes"></figure><p>Meaning</p><figure><img loading="lazy" src="./assets/22e952ce01d0242e9e.png" alt="Example or diagram from the original study notes"></figure><p>Cannot</p><p>box</p><p>store in fields of reference types</p><p>use across await</p><p>capture in lambdas</p><p>This guarantees memory safety.</p><p>Memory</p><p>Heap-safe version.</p><p>Can survive async.</p><figure><img loading="lazy" src="./assets/9a4555d228387b31d4.png" alt="Example or diagram from the original study notes"></figure><p>Convert</p><figure><img loading="lazy" src="./assets/ee5ec2a23dd614eb52.png" alt="Example or diagram from the original study notes"></figure><p>when needed.</p><p>Uses</p><p>Kestrel</p><p>JSON parser</p><p>Pipelines</p><p>Cryptography</p><p>Networking</p><p>High-performance parsers</p>','Probably the most difficult modern C# topic.
Normally
Creates
Span<T>
Creates
Example
Memory
No copy.
Why so fast?
It references existing memory.
No
allocation
copying
GC pressure
ref struct
Span is
Meaning
Cannot
box
store in fields of reference types
use across await
capture in lambdas
This guarantees memory safety.
Memory
Heap-safe version.
Can survive async.
Convert
when needed.
Uses
Kestrel
JSON parser
Pipelines
Cryptography
Networking
High-performance parsers',9);
INSERT INTO lessons VALUES ('m1-l34','m1',33,'11. Boxing and Unboxing — deeper dive','<p>Value types live inline.</p><p>Reference types live on heap.</p><p>Sometimes conversion is needed.</p><p>Boxing</p><figure><img loading="lazy" src="./assets/f170d959f5ede1a081.png" alt="Example or diagram from the original study notes"></figure><p>Runtime</p><figure><img loading="lazy" src="./assets/1a9e8190e9edaf51e2.png" alt="Example or diagram from the original study notes"></figure><p>Memory</p><figure><img loading="lazy" src="./assets/5f91d2f68b8e1aa6b7.png" alt="Example or diagram from the original study notes"></figure><p>Unboxing</p><figure><img loading="lazy" src="./assets/bfca678de19f6dcab1.png" alt="Example or diagram from the original study notes"></figure><p>Copy value back.</p><p>Why is boxing expensive?</p><p>Every boxing</p><figure><img loading="lazy" src="./assets/c186daae5a8cdd2432.png" alt="Example or diagram from the original study notes"></figure><p>Bad</p><figure><img loading="lazy" src="./assets/b98096c081bf6433c6.png" alt="Example or diagram from the original study notes"></figure><p>Boxes every integer.</p><p>Better</p><figure><img loading="lazy" src="./assets/620b17e1ddac79966e.png" alt="Example or diagram from the original study notes"></figure><p>No boxing.</p>','Value types live inline.
Reference types live on heap.
Sometimes conversion is needed.
Boxing
Runtime
Memory
Unboxing
Copy value back.
Why is boxing expensive?
Every boxing
Bad
Boxes every integer.
Better
No boxing.',7);
INSERT INTO lessons VALUES ('m1-l35','m1',34,'12. Dependency Injection Internals','<p>Many developers know how to register services.</p><p>Few know how the container works.</p><p>Registration</p><figure><img loading="lazy" src="./assets/6dcb485650a55d4666.png" alt="Example or diagram from the original study notes"></figure><p>Container stores</p><figure><img loading="lazy" src="./assets/c8a02db272c76b2ca2.png" alt="Example or diagram from the original study notes"></figure><p>When controller created</p><figure><img loading="lazy" src="./assets/2ba0c773621463ce05.png" alt="Example or diagram from the original study notes"></figure><p>Recursive process.</p><p>Constructor Selection</p><p>The built-in container chooses the public constructor it can satisfy. If there&#x27;s ambiguity, it throws an exception.</p><p>Scoped Lifetime</p><p>HTTP Request</p><p>↓</p><p>Scope Created</p><p>↓</p><p>Resolve Services</p><p>↓</p><p>Dispose Scope</p><p>Everything scoped is disposed.</p><p>Singleton</p><p>Application starts</p><p>↓</p><p>Create once (either immediately or lazily on first resolution)</p><p>↓</p><p>Reuse</p><p>Circular Dependency</p><figure><img loading="lazy" src="./assets/7938995d3cf22a87b0.png" alt="Example or diagram from the original study notes"></figure><p>Container detects</p><p>Throws exception.</p>','Many developers know how to register services.
Few know how the container works.
Registration
Container stores
When controller created
Recursive process.
Constructor Selection
The built-in container chooses the public constructor it can satisfy. If there''s ambiguity, it throws an exception.
Scoped Lifetime
HTTP Request
↓
Scope Created
↓
Resolve Services
↓
Dispose Scope
Everything scoped is disposed.
Singleton
Application starts
↓
Create once (either immediately or lazily on first resolution)
↓
Reuse
Circular Dependency
Container detects
Throws exception.',4);
INSERT INTO lessons VALUES ('m1-l36','m1',35,'13. Middleware Execution Order — deeper dive','<p>ASP.NET Core builds a pipeline.</p><figure><img loading="lazy" src="./assets/a93c16cf185b792837.png" alt="Example or diagram from the original study notes"></figure><p>Request goes down.</p><p>Response comes back up.</p><p>Example</p><figure><img loading="lazy" src="./assets/36dbe77f78bf5a7da8.png" alt="Example or diagram from the original study notes"></figure><p>Request</p><figure><img loading="lazy" src="./assets/8aad9f3cf54dc0c946.png" alt="Example or diagram from the original study notes"></figure><p>Response</p><figure><img loading="lazy" src="./assets/466ca3ff979bc9c3ea.png" alt="Example or diagram from the original study notes"></figure><p>Each middleware</p><figure><img loading="lazy" src="./assets/eeba00238618240434.png" alt="Example or diagram from the original study notes"></figure><p>passes execution onward.</p><p>If omitted</p><figure><img loading="lazy" src="./assets/079d1785054c6a5c48.png" alt="Example or diagram from the original study notes"></figure><p>Useful for</p><p>authentication failures</p><p>exception handling</p><p>maintenance mode</p><p>Exception Middleware</p><figure><img loading="lazy" src="./assets/2850a325d7b1e8466d.png" alt="Example or diagram from the original study notes"></figure><p>Without it</p><p>Application crashes or returns an unhandled error.</p>','ASP.NET Core builds a pipeline.
Request goes down.
Response comes back up.
Example
Request
Response
Each middleware
passes execution onward.
If omitted
Useful for
authentication failures
exception handling
maintenance mode
Exception Middleware
Without it
Application crashes or returns an unhandled error.',7);
INSERT INTO lessons VALUES ('m1-l37','m1',36,'14. Minimal APIs vs Controllers — deeper dive','<p>Minimal APIs were introduced to reduce ceremony.</p><p>Minimal API</p><figure><img loading="lazy" src="./assets/a434d6281dc5e9ddaa.png" alt="Example or diagram from the original study notes"></figure><p>One line.</p><p>Controller</p><figure><img loading="lazy" src="./assets/252b0dd8aaff06d756.png" alt="Example or diagram from the original study notes"></figure><p>More code.</p><p>More features.</p><p>Internal Differences</p><p>Minimal APIs use endpoint routing directly with delegates.</p><figure><img loading="lazy" src="./assets/ca0a8474802cc3dfca.png" alt="Example or diagram from the original study notes"></figure><p>Controllers go through additional MVC infrastructure.</p><figure><img loading="lazy" src="./assets/464e773e36dbf59716.png" alt="Example or diagram from the original study notes"></figure><p>That extra pipeline enables many enterprise features.</p><p>Controllers support</p><p>Filters</p><p>Model validation</p><p>API versioning</p><p>Action filters</p><p>Exception filters</p><p>Result filters</p><p>Controller inheritance</p><p>Rich conventions</p><p>Minimal APIs excel at</p><p>Microservices</p><p>Small APIs</p><p>Health checks</p><p>Internal services</p><p>Serverless functions</p><p>Lightweight CRUD</p><p>Lead-Level Recommendation</p><p>For an enterprise application like those commonly built at companies such as TransUnion, the decision is usually driven by complexity rather than performance:</p><p>Minimal APIs are a good fit for small, focused services, simple microservices, health checks, and lightweight endpoints where minimal ceremony is valuable.</p><p>Controllers are generally the better choice for large business applications because they provide a clearer organization, richer extensibility points (filters, conventions, model binding, versioning), and are easier for larger teams to maintain over time.</p><p>What a Lead Developer Is Expected to Know</p><p>Beyond definitions, interviewers often look for your understanding of why these features exist and their trade-offs. You should be comfortable discussing:</p><p>How IQueryable builds expression trees that EF Core translates into SQL, while IEnumerable operates on already-materialized data.</p><p>Why the generational garbage collector improves performance by assuming most objects die young.</p><p>Why managed applications can still leak memory through long-lived references such as events, static fields, caches, and timers.</p><p>How Span&lt;T&gt; achieves high performance by avoiding allocations and why its stack-only (ref struct) design enforces memory safety.</p><p>Why boxing creates heap allocations and why generics eliminate most boxing scenarios.</p><p>How the built-in dependency injection container recursively constructs an object graph and enforces service lifetimes.</p><p>Why middleware order matters because each component wraps the next one in the request/response pipeline.</p><p>When to choose Minimal APIs versus Controllers based on maintainability, architecture, and application complexity rather than assuming one is universally better.</p><p>If you can explain these topics—including the runtime behavior, performance implications, and appropriate design choices—you&#x27;ll be well prepared for the depth of questioning typically expected in a Lead .NET interview.</p><p>This is one of the most common .NET interview questions, especially for Senior and Lead Developer positions. Understanding the stack and the managed heap is fundamental to understanding memory management, garbage collection, and performance.</p>','Minimal APIs were introduced to reduce ceremony.
Minimal API
One line.
Controller
More code.
More features.
Internal Differences
Minimal APIs use endpoint routing directly with delegates.
Controllers go through additional MVC infrastructure.
That extra pipeline enables many enterprise features.
Controllers support
Filters
Model validation
API versioning
Action filters
Exception filters
Result filters
Controller inheritance
Rich conventions
Minimal APIs excel at
Microservices
Small APIs
Health checks
Internal services
Serverless functions
Lightweight CRUD
Lead-Level Recommendation
For an enterprise application like those commonly built at companies such as TransUnion, the decision is usually driven by complexity rather than performance:
Minimal APIs are a good fit for small, focused services, simple microservices, health checks, and lightweight endpoints where minimal ceremony is valuable.
Controllers are generally the better choice for large business applications because they provide a clearer organization, richer extensibility points (filters, conventions, model binding, versioning), and are easier for larger teams to maintain over time.
What a Lead Developer Is Expected to Know
Beyond definitions, interviewers often look for your understanding of why these features exist and their trade-offs. You should be comfortable discussing:
How IQueryable builds expression trees that EF Core translates into SQL, while IEnumerable operates on already-materialized data.
Why the generational garbage collector improves performance by assuming most objects die young.
Why managed applications can still leak memory through long-lived references such as events, static fields, caches, and timers.
How Span<T> achieves high performance by avoiding allocations and why its stack-only (ref struct) design enforces memory safety.
Why boxing creates heap allocations and why generics eliminate most boxing scenarios.
How the built-in dependency injection container recursively constructs an object graph and enforces service lifetimes.
Why middleware order matters because each component wraps the next one in the request/response pipeline.
When to choose Minimal APIs versus Controllers based on maintainability, architecture, and application complexity rather than assuming one is universally better.
If you can explain these topics—including the runtime behavior, performance implications, and appropriate design choices—you''ll be well prepared for the depth of questioning typically expected in a Lead .NET interview.
This is one of the most common .NET interview questions, especially for Senior and Lead Developer positions. Understanding the stack and the managed heap is fundamental to understanding memory management, garbage collection, and performance.',6);
INSERT INTO lessons VALUES ('m1-l38','m1',37,'What are the Stack and the Managed Heap?','<p>When your .NET application runs, the CLR (Common Language Runtime) manages memory using two primary areas:</p><p>Stack – stores execution-related data.</p><p>Managed Heap – stores objects created with new (reference types and boxed value types).</p><p>Think of them like this:</p><figure><img loading="lazy" src="./assets/c40d7c769d131680cc.png" alt="Example or diagram from the original study notes"></figure><p>The Stack</p><p>The stack is a region of memory used to manage method execution.</p><p>Each method call creates a stack frame.</p><p>Example:</p><figure><img loading="lazy" src="./assets/437a045ffda3e3be4e.png" alt="Example or diagram from the original study notes"></figure><p>When Main() starts:</p><figure><img loading="lazy" src="./assets/8977dc3142888bfc7c.png" alt="Example or diagram from the original study notes"></figure><p>When PrintAge() is called:</p><figure><img loading="lazy" src="./assets/e65643be81115962f5.png" alt="Example or diagram from the original study notes"></figure><p>When PrintAge() finishes, its stack frame is simply removed.</p><figure><img loading="lazy" src="./assets/0f42f48c25379c61cd.png" alt="Example or diagram from the original study notes"></figure><p>No garbage collection is required.</p><p>Characteristics of the Stack</p><p>Very fast allocation and deallocation.</p><p>Memory is automatically reclaimed when a method returns.</p><p>Stores:</p><p>Method parameters</p><p>Local variables</p><p>Value types (unless they&#x27;re fields of reference types)</p><p>References to heap objects</p><p>The stack follows a Last In, First Out (LIFO) structure.</p><p>Imagine stacking plates:</p><figure><img loading="lazy" src="./assets/cca52f561d1b674e66.png" alt="Example or diagram from the original study notes"></figure><p>The Managed Heap</p><p>The managed heap stores objects whose lifetime isn&#x27;t tied to a single method call.</p><p>Example:</p><figure><img loading="lazy" src="./assets/2ff339db345536a2c6.png" alt="Example or diagram from the original study notes"></figure><p>Memory looks like:</p><figure><img loading="lazy" src="./assets/54b3deb0bd3acfc32d.png" alt="Example or diagram from the original study notes"></figure><p>The variable customer is on the stack.</p><p>The actual object is on the managed heap.</p><p>Creating Multiple Objects</p><figure><img loading="lazy" src="./assets/a94df8dfdcc18bd11d.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/55b32d5e7b5c88f53e.png" alt="Example or diagram from the original study notes"></figure><p>Why Not Store Everything on the Stack?</p><p>Consider:</p><figure><img loading="lazy" src="./assets/dbb6d591af436fff8a.png" alt="Example or diagram from the original study notes"></figure><p>Suppose you pass it to another method.</p><figure><img loading="lazy" src="./assets/0ff88f77eb3488eb7a.png" alt="Example or diagram from the original study notes"></figure><p>If the object were stored on the stack, it would disappear when the creating method ended.</p><p>But other parts of the program might still need it.</p><p>Objects therefore live on the heap, where their lifetime is managed independently.</p><p>Value Types vs Reference Types</p><p>Value Types</p><figure><img loading="lazy" src="./assets/e6a0b81e324189fdb4.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/c4763c268cea479304.png" alt="Example or diagram from the original study notes"></figure><p>The value is stored directly.</p><p>Reference Types</p><figure><img loading="lazy" src="./assets/fa85a40b3f71f20dd9.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/caa2ca31742f0a14d4.png" alt="Example or diagram from the original study notes"></figure><p>What Happens During a Method Call?</p><p>Example:</p><figure><img loading="lazy" src="./assets/9c467843e563e7ba94.png" alt="Example or diagram from the original study notes"></figure><p>Before calling Print():</p><figure><img loading="lazy" src="./assets/3e5e79ddfdb03ae90e.png" alt="Example or diagram from the original study notes"></figure><p>Inside Print():</p><figure><img loading="lazy" src="./assets/0464a1df4e05ba301c.png" alt="Example or diagram from the original study notes"></figure><p>Both references point to the same object.</p><p>What Happens When the Method Ends?</p><p>When Run() finishes:</p><figure><img loading="lazy" src="./assets/b0c6d4ffdf8ef18bf3.png" alt="Example or diagram from the original study notes"></figure><p>The stack frame disappears immediately.</p><p>But what about the object?</p><figure><img loading="lazy" src="./assets/7ef88f531ec2b26051.png" alt="Example or diagram from the original study notes"></figure><p>Now no references point to it.</p><p>It&#x27;s called unreachable.</p><p>The Garbage Collector eventually removes it.</p><p>The Garbage Collector and the Heap</p><p>The GC periodically checks:</p><p>&quot;Can anything still reach this object?&quot;</p><p>If not:</p><figure><img loading="lazy" src="./assets/322eca58a3c2c69feb.png" alt="Example or diagram from the original study notes"></figure><p>This is why it&#x27;s called the managed heap—the CLR automatically manages object memory.</p><p>Stack vs Heap Performance</p><p>Allocating on the stack:</p><figure><img loading="lazy" src="./assets/2161cb493b606e0a24.png" alt="Example or diagram from the original study notes"></figure><p>Essentially just moves the stack pointer.</p><p>Very fast.</p><p>Allocating on the heap:</p><figure><img loading="lazy" src="./assets/79b818ab9d2234c35d.png" alt="Example or diagram from the original study notes"></figure><p>The CLR:</p><p>Finds available memory.</p><p>Creates the object.</p><p>Initializes its fields.</p><p>Returns a reference.</p><p>Eventually the GC must reclaim it.</p><p>Heap allocation is still very efficient in .NET, but it has more overhead than allocating a simple value on the stack.</p><p>Large Objects</p><p>Objects larger than about 85 KB are placed on the Large Object Heap (LOH).</p><p>Example:</p><figure><img loading="lazy" src="./assets/1ac4e4cb3bea7ee707.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/9940c56354e02e5e5d.png" alt="Example or diagram from the original study notes"></figure><p>Large objects are treated differently because moving them during garbage collection can be expensive.</p><p>Common Interview Questions</p><p>Where are strings stored?</p><figure><img loading="lazy" src="./assets/30e74ca16fd663e26e.png" alt="Example or diagram from the original study notes"></figure><p>The name reference is stored on the stack (if it&#x27;s a local variable), while the string object is stored on the managed heap. String literals are also interned by default, so identical literals can share the same heap object.</p><p>Where is a struct stored?</p><p>It depends.</p><p>Local variable:</p><figure><img loading="lazy" src="./assets/2be23bfd5b36f40895.png" alt="Example or diagram from the original study notes"></figure><p>Usually on the stack.</p><p>Inside a class:</p><figure><img loading="lazy" src="./assets/319564c99c761b09ca.png" alt="Example or diagram from the original study notes"></figure><p>The Point is stored inline as part of the Customer object on the heap.</p><p>So the correct answer is:</p><p>Value types are stored wherever their containing object is stored.</p><p>Is everything on the stack automatically faster?</p><p>Not always.</p><p>Large structs can be slower because copying them is expensive.</p><p>Example:</p><figure><img loading="lazy" src="./assets/1f47985baed4b2c08d.png" alt="Example or diagram from the original study notes"></figure><p>Every assignment copies all the fields.</p><p>Lead Developer Interview Answer</p><p>If an interviewer asks, &quot;Explain the managed heap and the stack,&quot; a strong answer would be:</p><p>&quot;The stack stores execution-related data such as method frames, parameters, local variables, and references. It&#x27;s a LIFO structure, so allocation and deallocation are extremely fast because memory is reclaimed automatically when methods return. The managed heap stores objects whose lifetime isn&#x27;t tied to a single method call, such as instances of classes, arrays, and strings. The CLR manages the heap through the Garbage Collector, which periodically identifies unreachable objects and reclaims their memory. In practice, local value types are typically stored on the stack, while local reference variables store only references on the stack, with the actual objects residing on the managed heap. A value type that&#x27;s a field of a reference type is stored inline within that object on the heap.&quot;</p>','When your .NET application runs, the CLR (Common Language Runtime) manages memory using two primary areas:
Stack – stores execution-related data.
Managed Heap – stores objects created with new (reference types and boxed value types).
Think of them like this:
The Stack
The stack is a region of memory used to manage method execution.
Each method call creates a stack frame.
Example:
When Main() starts:
When PrintAge() is called:
When PrintAge() finishes, its stack frame is simply removed.
No garbage collection is required.
Characteristics of the Stack
Very fast allocation and deallocation.
Memory is automatically reclaimed when a method returns.
Stores:
Method parameters
Local variables
Value types (unless they''re fields of reference types)
References to heap objects
The stack follows a Last In, First Out (LIFO) structure.
Imagine stacking plates:
The Managed Heap
The managed heap stores objects whose lifetime isn''t tied to a single method call.
Example:
Memory looks like:
The variable customer is on the stack.
The actual object is on the managed heap.
Creating Multiple Objects
Why Not Store Everything on the Stack?
Consider:
Suppose you pass it to another method.
If the object were stored on the stack, it would disappear when the creating method ended.
But other parts of the program might still need it.
Objects therefore live on the heap, where their lifetime is managed independently.
Value Types vs Reference Types
Value Types
The value is stored directly.
Reference Types
What Happens During a Method Call?
Example:
Before calling Print():
Inside Print():
Both references point to the same object.
What Happens When the Method Ends?
When Run() finishes:
The stack frame disappears immediately.
But what about the object?
Now no references point to it.
It''s called unreachable.
The Garbage Collector eventually removes it.
The Garbage Collector and the Heap
The GC periodically checks:
"Can anything still reach this object?"
If not:
This is why it''s called the managed heap—the CLR automatically manages object memory.
Stack vs Heap Performance
Allocating on the stack:
Essentially just moves the stack pointer.
Very fast.
Allocating on the heap:
The CLR:
Finds available memory.
Creates the object.
Initializes its fields.
Returns a reference.
Eventually the GC must reclaim it.
Heap allocation is still very efficient in .NET, but it has more overhead than allocating a simple value on the stack.
Large Objects
Objects larger than about 85 KB are placed on the Large Object Heap (LOH).
Example:
Large objects are treated differently because moving them during garbage collection can be expensive.
Common Interview Questions
Where are strings stored?
The name reference is stored on the stack (if it''s a local variable), while the string object is stored on the managed heap. String literals are also interned by default, so identical literals can share the same heap object.
Where is a struct stored?
It depends.
Local variable:
Usually on the stack.
Inside a class:
The Point is stored inline as part of the Customer object on the heap.
So the correct answer is:
Value types are stored wherever their containing object is stored.
Is everything on the stack automatically faster?
Not always.
Large structs can be slower because copying them is expensive.
Example:
Every assignment copies all the fields.
Lead Developer Interview Answer
If an interviewer asks, "Explain the managed heap and the stack," a strong answer would be:
"The stack stores execution-related data such as method frames, parameters, local variables, and references. It''s a LIFO structure, so allocation and deallocation are extremely fast because memory is reclaimed automatically when methods return. The managed heap stores objects whose lifetime isn''t tied to a single method call, such as instances of classes, arrays, and strings. The CLR manages the heap through the Garbage Collector, which periodically identifies unreachable objects and reclaims their memory. In practice, local value types are typically stored on the stack, while local reference variables store only references on the stack, with the actual objects residing on the managed heap. A value type that''s a field of a reference type is stored inline within that object on the heap."',34);
INSERT INTO modules VALUES ('m2',1,'ASP.NET Core','Web APIs, security, middleware and production readiness','globe','2-ASP.Net(1).docx');
INSERT INTO lessons VALUES ('m2-l2','m2',0,'ASP.NET Core','<p>Absolutely. For a .NET Lead Developer interview (especially at companies like TransUnion), interviewers usually expect you to go beyond definitions. They want to understand how these technologies work internally, when to use them, and the trade-offs.</p>','Absolutely. For a .NET Lead Developer interview (especially at companies like TransUnion), interviewers usually expect you to go beyond definitions. They want to understand how these technologies work internally, when to use them, and the trade-offs.',2);
INSERT INTO lessons VALUES ('m2-l3','m2',1,'Middleware Pipeline','<p>What is Middleware?</p><p>Middleware is software that sits in the HTTP request pipeline.</p><p>Every request goes through a chain of middleware components before reaching the controller, and every response goes back through the same chain.</p><figure><img loading="lazy" src="./assets/b02d2c8ec847ade1b4.png" alt="Example or diagram from the original study notes"></figure><p>Each middleware can:</p><p>Continue to the next middleware</p><p>Stop the pipeline</p><p>Modify the request</p><p>Modify the response</p><p>Example:</p><figure><img loading="lazy" src="./assets/799218a1c9ab2c70aa.png" alt="Example or diagram from the original study notes"></figure><p>Execution order:</p><figure><img loading="lazy" src="./assets/90baee0561a002e5ec.png" alt="Example or diagram from the original study notes"></figure><p>Important built-in middleware</p><figure><img loading="lazy" src="./assets/bbbb5bed179725a7fc.png" alt="Example or diagram from the original study notes"></figure><p>Interview question:</p><p>Why must Authentication come before Authorization?</p><p>Because Authorization needs an authenticated user.</p><p>If Authorization runs first:</p><figure><img loading="lazy" src="./assets/2777252a3ac6a3283d.png" alt="Example or diagram from the original study notes"></figure><p>Custom Middleware</p><figure><img loading="lazy" src="./assets/be6f9d9566ce262b1d.png" alt="Example or diagram from the original study notes"></figure><p>Register:</p><figure><img loading="lazy" src="./assets/f3b414b616a8a520dd.png" alt="Example or diagram from the original study notes"></figure>','What is Middleware?
Middleware is software that sits in the HTTP request pipeline.
Every request goes through a chain of middleware components before reaching the controller, and every response goes back through the same chain.
Each middleware can:
Continue to the next middleware
Stop the pipeline
Modify the request
Modify the response
Example:
Execution order:
Important built-in middleware
Interview question:
Why must Authentication come before Authorization?
Because Authorization needs an authenticated user.
If Authorization runs first:
Custom Middleware
Register:',7);
INSERT INTO lessons VALUES ('m2-l4','m2',2,'Authentication vs Authorization','<p>This is probably the most common interview question.</p><p>Authentication</p><p>Who are you?</p><p>Authorization</p><p>What are you allowed to do?</p><p>Example</p><figure><img loading="lazy" src="./assets/7b9e71a6c3487b28fb.png" alt="Example or diagram from the original study notes"></figure><p>Example</p><figure><img loading="lazy" src="./assets/bcf5c7eed87b2121d8.png" alt="Example or diagram from the original study notes"></figure><p>means</p><p>Authenticated users only.</p><figure><img loading="lazy" src="./assets/9b077879702108bfa3.png" alt="Example or diagram from the original study notes"></figure><p>means</p><p>Only authenticated Admins.</p><p>Interview follow-up</p><p>Where is the authenticated user stored?</p><p>Inside</p><figure><img loading="lazy" src="./assets/89e2c92d718673afb8.png" alt="Example or diagram from the original study notes"></figure><p>which is a</p><figure><img loading="lazy" src="./assets/fc0ffca294be3fe0de.png" alt="Example or diagram from the original study notes"></figure>','This is probably the most common interview question.
Authentication
Who are you?
Authorization
What are you allowed to do?
Example
Example
means
Authenticated users only.
means
Only authenticated Admins.
Interview follow-up
Where is the authenticated user stored?
Inside
which is a',5);
INSERT INTO lessons VALUES ('m2-l5','m2',3,'JWT (JSON Web Token)','<p>JWT is a self-contained token.</p><p>Instead of storing sessions on the server, all information travels inside the token.</p><p>Structure</p><figure><img loading="lazy" src="./assets/22a672c33084f95a87.png" alt="Example or diagram from the original study notes"></figure><p>Example</p><figure><img loading="lazy" src="./assets/0acf54aa9ab610735b.png" alt="Example or diagram from the original study notes"></figure><p>Header</p><figure><img loading="lazy" src="./assets/1a198d72d6af449c0e.png" alt="Example or diagram from the original study notes"></figure><p>Payload</p><figure><img loading="lazy" src="./assets/8357060451ab825401.png" alt="Example or diagram from the original study notes"></figure><p>Signature</p><p>Prevents tampering.</p><p>Flow</p><figure><img loading="lazy" src="./assets/6546ec7d8b12061586.png" alt="Example or diagram from the original study notes"></figure><p>Why JWT?</p><p>Advantages</p><p>✔ Stateless</p><p>✔ Fast</p><p>✔ Scalable</p><p>Disadvantages</p><p>Revoking tokens is harder.</p><p>Interview question</p><p>Where should JWT be stored?</p><p>Preferred:</p><figure><img loading="lazy" src="./assets/22f865b2c30b2fc0c3.png" alt="Example or diagram from the original study notes"></figure><p>Less secure:</p><figure><img loading="lazy" src="./assets/8f10874520850085a8.png" alt="Example or diagram from the original study notes"></figure><p>because JavaScript can access it.</p>','JWT is a self-contained token.
Instead of storing sessions on the server, all information travels inside the token.
Structure
Example
Header
Payload
Signature
Prevents tampering.
Flow
Why JWT?
Advantages
✔ Stateless
✔ Fast
✔ Scalable
Disadvantages
Revoking tokens is harder.
Interview question
Where should JWT be stored?
Preferred:
Less secure:
because JavaScript can access it.',7);
INSERT INTO lessons VALUES ('m2-l6','m2',4,'OAuth2','<p>OAuth2 is NOT authentication.</p><p>This is one of the favorite interview trick questions.</p><p>OAuth2 is</p><p>Authorization framework.</p><p>It allows one application to access another application&#x27;s resources.</p><p>Example</p><figure><img loading="lazy" src="./assets/3306e020ac87c44fa4.png" alt="Example or diagram from the original study notes"></figure><p>No password is shared.</p>','OAuth2 is NOT authentication.
This is one of the favorite interview trick questions.
OAuth2 is
Authorization framework.
It allows one application to access another application''s resources.
Example
No password is shared.',2);
INSERT INTO lessons VALUES ('m2-l7','m2',5,'OAuth2 Roles','<p>Resource Owner</p><p>User</p><p>Client</p><p>Application</p><p>Authorization Server</p><p>Issues tokens</p><p>Resource Server</p><p>API</p>','Resource Owner
User
Client
Application
Authorization Server
Issues tokens
Resource Server
API',2);
INSERT INTO lessons VALUES ('m2-l8','m2',6,'Common Grant Types','<p>Authorization Code + PKCE</p><p>Most secure</p><p>Client Credentials</p><p>Machine-to-machine</p><p>Refresh Token</p><p>Renew access token</p><p>Device Code</p><p>TVs</p><p>Interview question</p><p>When do you use Client Credentials?</p><p>Backend service calling another backend.</p>','Authorization Code + PKCE
Most secure
Client Credentials
Machine-to-machine
Refresh Token
Renew access token
Device Code
TVs
Interview question
When do you use Client Credentials?
Backend service calling another backend.',2);
INSERT INTO lessons VALUES ('m2-l9','m2',7,'OpenID Connect (OIDC)','<p>OpenID Connect sits on top of OAuth2.</p><p>OAuth2</p><p>Authorization</p><p>OIDC</p><p>Authentication</p><p>OIDC introduces</p><figure><img loading="lazy" src="./assets/7e3ef85512920a6fa0.png" alt="Example or diagram from the original study notes"></figure><p>which identifies the user.</p><p>Flow</p><figure><img loading="lazy" src="./assets/b0c8168f367ac967a4.png" alt="Example or diagram from the original study notes"></figure><p>Interview question</p><p>Difference between OAuth2 and OIDC?</p><p>OAuth2</p><p>Access to APIs</p><p>OIDC</p><p>User login</p>','OpenID Connect sits on top of OAuth2.
OAuth2
Authorization
OIDC
Authentication
OIDC introduces
which identifies the user.
Flow
Interview question
Difference between OAuth2 and OIDC?
OAuth2
Access to APIs
OIDC
User login',2);
INSERT INTO lessons VALUES ('m2-l10','m2',8,'Policy-Based Authorization','<p>Instead of checking roles, you create policies.</p><p>Example</p><figure><img loading="lazy" src="./assets/bdbabf3ce9df257e5e.png" alt="Example or diagram from the original study notes"></figure><p>Controller</p><figure><img loading="lazy" src="./assets/ca5c20bd03181b4497.png" alt="Example or diagram from the original study notes"></figure><p>You can combine</p><p>Roles</p><p>Claims</p><p>Custom logic</p><p>Custom Requirement</p><figure><img loading="lazy" src="./assets/336a4766f711dbdc51.png" alt="Example or diagram from the original study notes"></figure><p>Custom Handler</p><figure><img loading="lazy" src="./assets/5f894a909650346c7d.png" alt="Example or diagram from the original study notes"></figure><p>Interview question</p><p>Why policies instead of roles?</p><p>Because business rules are more flexible than role names.</p>','Instead of checking roles, you create policies.
Example
Controller
You can combine
Roles
Claims
Custom logic
Custom Requirement
Custom Handler
Interview question
Why policies instead of roles?
Because business rules are more flexible than role names.',4);
INSERT INTO lessons VALUES ('m2-l11','m2',9,'Rate Limiting','<p>Prevents abuse.</p><p>Example</p><figure><img loading="lazy" src="./assets/49a1d1a8f53dab8395.png" alt="Example or diagram from the original study notes"></figure><p>.NET includes built-in rate limiting.</p><p>Example</p><figure><img loading="lazy" src="./assets/82f3e20e0e41000fc4.png" alt="Example or diagram from the original study notes"></figure><p>Enable</p><figure><img loading="lazy" src="./assets/25b34ac29ccff8bafe.png" alt="Example or diagram from the original study notes"></figure><p>Controller</p><figure><img loading="lazy" src="./assets/b0e2c614b7141f868f.png" alt="Example or diagram from the original study notes"></figure><p>Interview question</p><p>Different strategies</p><p>Fixed Window</p><figure><img loading="lazy" src="./assets/d8edf3bf5a4b4fc11a.png" alt="Example or diagram from the original study notes"></figure><p>Sliding Window</p><p>Smoother.</p><p>Token Bucket</p><p>Most common in cloud APIs.</p><p>Concurrency Limiter</p><p>Limits simultaneous requests.</p>','Prevents abuse.
Example
.NET includes built-in rate limiting.
Example
Enable
Controller
Interview question
Different strategies
Fixed Window
Sliding Window
Smoother.
Token Bucket
Most common in cloud APIs.
Concurrency Limiter
Limits simultaneous requests.',5);
INSERT INTO lessons VALUES ('m2-l12','m2',10,'Global Exception Handling','<p>Instead of</p><figure><img loading="lazy" src="./assets/7eeef874d5632ead8d.png" alt="Example or diagram from the original study notes"></figure><p>Use centralized handling.</p><figure><img loading="lazy" src="./assets/ecb4c8bb447379aa69.png" alt="Example or diagram from the original study notes"></figure><p>or</p><figure><img loading="lazy" src="./assets/9f2066f1b3cc20c299.png" alt="Example or diagram from the original study notes"></figure><p>(.NET 8+)</p><p>Example</p><figure><img loading="lazy" src="./assets/407a37da7f03d5a099.png" alt="Example or diagram from the original study notes"></figure><p>Benefits</p><p>Consistent responses</p><p>Centralized logging</p><p>Easier maintenance</p><p>Interview question</p><p>Should you return exception details?</p><p>No.</p><p>Return</p><figure><img loading="lazy" src="./assets/d0e33d633e0265ffe7.png" alt="Example or diagram from the original study notes"></figure><p>instead.</p>','Instead of
Use centralized handling.
or
(.NET 8+)
Example
Benefits
Consistent responses
Centralized logging
Easier maintenance
Interview question
Should you return exception details?
No.
Return
instead.',5);
INSERT INTO lessons VALUES ('m2-l13','m2',11,'Logging','<p>ASP.NET Core uses the ILogger&lt;T&gt; abstraction, which supports multiple logging providers (Console, Debug, Event Log, cloud services, etc.).</p><p>Example</p><figure><img loading="lazy" src="./assets/7e31aed59d06623d43.png" alt="Example or diagram from the original study notes"></figure><p>Log Levels</p><figure><img loading="lazy" src="./assets/bead44ac3ea7011970.png" alt="Example or diagram from the original study notes"></figure><p>Structured Logging</p><p>Prefer:</p><figure><img loading="lazy" src="./assets/78fe96e9cf6f37050a.png" alt="Example or diagram from the original study notes"></figure><p>instead of string interpolation.</p><p>Why?</p><p>Logging providers like Serilog or Application Insights can index properties.</p><p>Interview question</p><p>What should never be logged?</p><p>Passwords</p><p>Tokens</p><p>Credit cards</p><p>Secrets</p><p>Personally identifiable information (unless explicitly required and protected)</p>','ASP.NET Core uses the ILogger<T> abstraction, which supports multiple logging providers (Console, Debug, Event Log, cloud services, etc.).
Example
Log Levels
Structured Logging
Prefer:
instead of string interpolation.
Why?
Logging providers like Serilog or Application Insights can index properties.
Interview question
What should never be logged?
Passwords
Tokens
Credit cards
Secrets
Personally identifiable information (unless explicitly required and protected)',3);
INSERT INTO lessons VALUES ('m2-l14','m2',12,'Configuration','<p>ASP.NET Core combines configuration from multiple providers.</p><p>Priority (highest to lowest)</p><figure><img loading="lazy" src="./assets/6d0e3fd52293de6867.png" alt="Example or diagram from the original study notes"></figure><p>Accessing configuration</p><figure><img loading="lazy" src="./assets/6ebad77b651fe3ade8.png" alt="Example or diagram from the original study notes"></figure><p>Preferred approach: Options Pattern</p><figure><img loading="lazy" src="./assets/872dd314ccef0cb491.png" alt="Example or diagram from the original study notes"></figure><p>Consume via dependency injection</p><figure><img loading="lazy" src="./assets/c8e6bf364613bfeeea.png" alt="Example or diagram from the original study notes"></figure><p>For dynamic configuration reloads, IOptionsSnapshot&lt;T&gt; (per request) or IOptionsMonitor&lt;T&gt; (singleton scenarios) may be appropriate.</p>','ASP.NET Core combines configuration from multiple providers.
Priority (highest to lowest)
Accessing configuration
Preferred approach: Options Pattern
Consume via dependency injection
For dynamic configuration reloads, IOptionsSnapshot<T> (per request) or IOptionsMonitor<T> (singleton scenarios) may be appropriate.',4);
INSERT INTO lessons VALUES ('m2-l15','m2',13,'Health Checks','<p>Health checks allow external systems (load balancers, Kubernetes, monitoring tools) to verify whether an application is healthy.</p><p>Enable them</p><figure><img loading="lazy" src="./assets/862aee94fa9ffe98b9.png" alt="Example or diagram from the original study notes"></figure><p>Map an endpoint</p><figure><img loading="lazy" src="./assets/04c4d816fc6c522a31.png" alt="Example or diagram from the original study notes"></figure><p>Typical response</p><figure><img loading="lazy" src="./assets/9e0d3a6d8a39768744.png" alt="Example or diagram from the original study notes"></figure><p>or</p><figure><img loading="lazy" src="./assets/efe8456ea5c1ea3a94.png" alt="Example or diagram from the original study notes"></figure><p>Custom health check</p><figure><img loading="lazy" src="./assets/cb904cac867de44bb4.png" alt="Example or diagram from the original study notes"></figure><p>Common checks</p><p>Database connectivity</p><p>Redis</p><p>Message brokers (RabbitMQ, ActiveMQ, Azure Service Bus)</p><p>External APIs</p><p>Disk space</p><p>Interview question</p><p>Why use health checks?</p><p>They enable orchestrators and monitoring systems to automatically detect unhealthy instances, stop sending traffic to them, and restart or replace them if necessary.</p>','Health checks allow external systems (load balancers, Kubernetes, monitoring tools) to verify whether an application is healthy.
Enable them
Map an endpoint
Typical response
or
Custom health check
Common checks
Database connectivity
Redis
Message brokers (RabbitMQ, ActiveMQ, Azure Service Bus)
External APIs
Disk space
Interview question
Why use health checks?
They enable orchestrators and monitoring systems to automatically detect unhealthy instances, stop sending traffic to them, and restart or replace them if necessary.',5);
INSERT INTO lessons VALUES ('m2-l16','m2',14,'API Versioning','<p>Versioning lets you evolve an API without breaking existing clients.</p><p>Common approaches</p><p>1. URL Versioning</p><figure><img loading="lazy" src="./assets/11b4ed37ef7dabe221.png" alt="Example or diagram from the original study notes"></figure><p>Most common and easiest to understand.</p><p>2. Query String</p><figure><img loading="lazy" src="./assets/98fdf9d17a3e7bf6d2.png" alt="Example or diagram from the original study notes"></figure><p>3. Header Versioning</p><figure><img loading="lazy" src="./assets/06cbf0b5ea135545ff.png" alt="Example or diagram from the original study notes"></figure><p>4. Media Type Versioning</p><figure><img loading="lazy" src="./assets/4201e7b29825c08dc1.png" alt="Example or diagram from the original study notes"></figure><p>Controller example</p><figure><img loading="lazy" src="./assets/ba879a24cd2306554f.png" alt="Example or diagram from the original study notes"></figure><p>Interview question</p><p>What is the best versioning strategy?</p><p>There isn&#x27;t a universal answer—it depends on the API&#x27;s consumers and governance. However, for public REST APIs, URL versioning (/api/v1/...) is the most common because it&#x27;s explicit, easy to document, cache-friendly, and simple for clients to adopt. Large organizations with strict API governance may prefer header or media-type versioning to keep resource URLs stable.</p><p>Questions You Are Very Likely to Be Asked</p><p>Explain how the ASP.NET Core middleware pipeline works.</p><p>Why must UseAuthentication() execute before UseAuthorization()?</p><p>What&#x27;s the difference between Authentication and Authorization?</p><p>Explain the structure of a JWT and how its signature protects against tampering.</p><p>What&#x27;s the difference between OAuth 2.0 and OpenID Connect?</p><p>When would you use the Client Credentials flow versus Authorization Code with PKCE?</p><p>How do policy-based authorization and role-based authorization differ?</p><p>How would you implement rate limiting for a public API?</p><p>How do you implement centralized exception handling in modern ASP.NET Core?</p><p>What are the advantages of structured logging?</p><p>Explain the ASP.NET Core configuration provider precedence and the Options pattern.</p><p>Why are health check endpoints important in cloud-native deployments?</p><p>What API versioning strategy would you choose for a public API, and why?</p><p>Being able to answer these questions with both conceptual explanations and practical examples is typically expected from a Senior or Lead ASP.NET Core developer.</p>','Versioning lets you evolve an API without breaking existing clients.
Common approaches
1. URL Versioning
Most common and easiest to understand.
2. Query String
3. Header Versioning
4. Media Type Versioning
Controller example
Interview question
What is the best versioning strategy?
There isn''t a universal answer—it depends on the API''s consumers and governance. However, for public REST APIs, URL versioning (/api/v1/...) is the most common because it''s explicit, easy to document, cache-friendly, and simple for clients to adopt. Large organizations with strict API governance may prefer header or media-type versioning to keep resource URLs stable.
Questions You Are Very Likely to Be Asked
Explain how the ASP.NET Core middleware pipeline works.
Why must UseAuthentication() execute before UseAuthorization()?
What''s the difference between Authentication and Authorization?
Explain the structure of a JWT and how its signature protects against tampering.
What''s the difference between OAuth 2.0 and OpenID Connect?
When would you use the Client Credentials flow versus Authorization Code with PKCE?
How do policy-based authorization and role-based authorization differ?
How would you implement rate limiting for a public API?
How do you implement centralized exception handling in modern ASP.NET Core?
What are the advantages of structured logging?
Explain the ASP.NET Core configuration provider precedence and the Options pattern.
Why are health check endpoints important in cloud-native deployments?
What API versioning strategy would you choose for a public API, and why?
Being able to answer these questions with both conceptual explanations and practical examples is typically expected from a Senior or Lead ASP.NET Core developer.',7);
INSERT INTO modules VALUES ('m3',2,'Entity Framework Core','Data access, performance and persistence','database','3-Entity Framework(1).docx');
INSERT INTO lessons VALUES ('m3-l2','m3',0,'Entity Framework Core','<p>Absolutely. For a Senior/Lead .NET Developer interview, these are some of the most common Entity Framework Core questions. Interviewers usually expect not only the definition but also when to use each feature, its performance implications, and potential pitfalls.</p>','Absolutely. For a Senior/Lead .NET Developer interview, these are some of the most common Entity Framework Core questions. Interviewers usually expect not only the definition but also when to use each feature, its performance implications, and potential pitfalls.',2);
INSERT INTO lessons VALUES ('m3-l3','m3',1,'Tracking vs NoTracking','<p>This is one of the most common EF Core interview questions.</p><p>What is Tracking?</p><p>By default, EF Core tracks every entity it retrieves.</p><p>The Change Tracker remembers:</p><p>Original values</p><p>Current values</p><p>Navigation relationships</p><p>Whether the entity has changed</p><p>Example:</p><figure><img loading="lazy" src="./assets/b0c9c05d9a8cc21bb9.png" alt="Example or diagram from the original study notes"></figure><p>No Update() is needed because EF already knows the entity changed.</p><p>Internally:</p><figure><img loading="lazy" src="./assets/7314d251e270c19457.png" alt="Example or diagram from the original study notes"></figure><p>NoTracking</p><p>Sometimes you&#x27;re only reading data.</p><p>Tracking every object wastes:</p><p>Memory</p><p>CPU</p><p>Change detection time</p><p>Use:</p><figure><img loading="lazy" src="./assets/d85d730c980bbd154e.png" alt="Example or diagram from the original study notes"></figure><p>Now EF skips the Change Tracker.</p><p>Advantages:</p><p>Faster</p><p>Less memory</p><p>Better for APIs</p><p>Better for reports</p><p>Performance difference</p><p>Tracking:</p><figure><img loading="lazy" src="./assets/b9990188c90a2d5629.png" alt="Example or diagram from the original study notes"></figure><p>NoTracking</p><figure><img loading="lazy" src="./assets/6aa6ebf4686312b73a.png" alt="Example or diagram from the original study notes"></figure><p>Large queries may be 20–50% faster with AsNoTracking().</p><p>When should you use each?</p><p>Use Tracking when:</p><p>Editing data</p><p>Saving changes</p><p>Unit of Work</p><p>Use NoTracking when:</p><p>GET endpoints</p><p>Reports</p><p>Dashboards</p><p>Search pages</p><p>Interview Question</p><p>Why shouldn&#x27;t every query use Tracking?</p><p>Because Change Tracking consumes memory and CPU. If you&#x27;re not updating entities, it&#x27;s unnecessary overhead.</p>','This is one of the most common EF Core interview questions.
What is Tracking?
By default, EF Core tracks every entity it retrieves.
The Change Tracker remembers:
Original values
Current values
Navigation relationships
Whether the entity has changed
Example:
No Update() is needed because EF already knows the entity changed.
Internally:
NoTracking
Sometimes you''re only reading data.
Tracking every object wastes:
Memory
CPU
Change detection time
Use:
Now EF skips the Change Tracker.
Advantages:
Faster
Less memory
Better for APIs
Better for reports
Performance difference
Tracking:
NoTracking
Large queries may be 20–50% faster with AsNoTracking().
When should you use each?
Use Tracking when:
Editing data
Saving changes
Unit of Work
Use NoTracking when:
GET endpoints
Reports
Dashboards
Search pages
Interview Question
Why shouldn''t every query use Tracking?
Because Change Tracking consumes memory and CPU. If you''re not updating entities, it''s unnecessary overhead.',6);
INSERT INTO lessons VALUES ('m3-l4','m3',2,'Lazy Loading','<p>Lazy Loading loads related entities only when accessed.</p><p>Example:</p><figure><img loading="lazy" src="./assets/a78bea3303c3897bb7.png" alt="Example or diagram from the original study notes"></figure><p>Query:</p><figure><img loading="lazy" src="./assets/29b753bde51e89d770.png" alt="Example or diagram from the original study notes"></figure><p>EF automatically issues another SQL query.</p><p>Without Lazy Loading</p><figure><img loading="lazy" src="./assets/ce6e4cb495210a5555.png" alt="Example or diagram from the original study notes"></figure><p>Later:</p><figure><img loading="lazy" src="./assets/e04fbeac8f11958e69.png" alt="Example or diagram from the original study notes"></figure><p>Problem: N+1 Query</p><p>Imagine:</p><figure><img loading="lazy" src="./assets/947a078fa04e0ac85e.png" alt="Example or diagram from the original study notes"></figure><p>EF executes:</p><figure><img loading="lazy" src="./assets/f8c07fc678f36a2a7e.png" alt="Example or diagram from the original study notes"></figure><p>100 customers</p><p>↓</p><p>101 SQL queries</p><p>Huge performance problem.</p><p>Better approaches</p><p>Eager Loading</p><figure><img loading="lazy" src="./assets/ef933915c45e16127d.png" alt="Example or diagram from the original study notes"></figure><p>Explicit Loading</p><figure><img loading="lazy" src="./assets/580edace56b566be7e.png" alt="Example or diagram from the original study notes"></figure><p>Interview Answer</p><p>Most enterprise applications disable Lazy Loading because it can hide expensive database calls and cause N+1 query problems.</p>','Lazy Loading loads related entities only when accessed.
Example:
Query:
EF automatically issues another SQL query.
Without Lazy Loading
Later:
Problem: N+1 Query
Imagine:
EF executes:
100 customers
↓
101 SQL queries
Huge performance problem.
Better approaches
Eager Loading
Explicit Loading
Interview Answer
Most enterprise applications disable Lazy Loading because it can hide expensive database calls and cause N+1 query problems.',8);
INSERT INTO lessons VALUES ('m3-l5','m3',3,'Split Queries','<p>Suppose:</p><figure><img loading="lazy" src="./assets/9a3740a12bee0d66e7.png" alt="Example or diagram from the original study notes"></figure><p>EF generates one giant JOIN.</p><figure><img loading="lazy" src="./assets/3143d56cf899bbda4b.png" alt="Example or diagram from the original study notes"></figure><p>If a customer has:</p><p>10 Orders</p><p>20 Addresses</p><p>Result:</p><figure><img loading="lazy" src="./assets/d8954ac86b332e5885.png" alt="Example or diagram from the original study notes"></figure><p>Data explosion.</p><p>Split Query</p><figure><img loading="lazy" src="./assets/6de198276417a0963e.png" alt="Example or diagram from the original study notes"></figure><p>Now EF executes:</p><p>Query 1</p><figure><img loading="lazy" src="./assets/abd27e654fe301c2c0.png" alt="Example or diagram from the original study notes"></figure><p>Query 2</p><figure><img loading="lazy" src="./assets/57eb8dcf625f6a915e.png" alt="Example or diagram from the original study notes"></figure><p>Query 3</p><figure><img loading="lazy" src="./assets/67370e222184a58c1a.png" alt="Example or diagram from the original study notes"></figure><p>EF combines them in memory.</p><p>Advantages:</p><p>Less duplicated data</p><p>Better performance</p><p>Lower memory</p><p>Single Query vs Split Query</p><p>Single Query</p><figure><img loading="lazy" src="./assets/912e4ca8e376ffe0de.png" alt="Example or diagram from the original study notes"></figure><p>Split Query</p><figure><img loading="lazy" src="./assets/f8c5be6bd5b1f867dc.png" alt="Example or diagram from the original study notes"></figure>','Suppose:
EF generates one giant JOIN.
If a customer has:
10 Orders
20 Addresses
Result:
Data explosion.
Split Query
Now EF executes:
Query 1
Query 2
Query 3
EF combines them in memory.
Advantages:
Less duplicated data
Better performance
Lower memory
Single Query vs Split Query
Single Query
Split Query',9);
INSERT INTO lessons VALUES ('m3-l6','m3',4,'Compiled Queries','<p>Normally EF does:</p><figure><img loading="lazy" src="./assets/296c951519d941d0cf.png" alt="Example or diagram from the original study notes"></figure><p>Translation takes time.</p><p>If the same query runs thousands of times:</p><p>Compile it.</p><p>Example:</p><figure><img loading="lazy" src="./assets/917fc6b208278e0e4f.png" alt="Example or diagram from the original study notes"></figure><p>Usage:</p><figure><img loading="lazy" src="./assets/de1a18a46c2399a6bd.png" alt="Example or diagram from the original study notes"></figure><p>Benefits:</p><p>Skip query compilation</p><p>Lower CPU</p><p>High throughput APIs</p><p>When should you use it?</p><p>Useful for:</p><p>Frequently executed queries</p><p>High-performance APIs</p><p>Background services</p><p>Not useful for:</p><p>One-off queries</p>','Normally EF does:
Translation takes time.
If the same query runs thousands of times:
Compile it.
Example:
Usage:
Benefits:
Skip query compilation
Lower CPU
High throughput APIs
When should you use it?
Useful for:
Frequently executed queries
High-performance APIs
Background services
Not useful for:
One-off queries',3);
INSERT INTO lessons VALUES ('m3-l7','m3',5,'ExecuteUpdate','<p>Introduced in EF Core 7.</p><p>Old way:</p><figure><img loading="lazy" src="./assets/c78ef0dad18b8b2ee7.png" alt="Example or diagram from the original study notes"></figure><p>Loads every row into memory.</p><p>ExecuteUpdate:</p><figure><img loading="lazy" src="./assets/343ba441122e2eaf33.png" alt="Example or diagram from the original study notes"></figure><p>Generated SQL:</p><figure><img loading="lazy" src="./assets/e40e221ac7edbf7f56.png" alt="Example or diagram from the original study notes"></figure><p>Advantages:</p><p>No entity loading</p><p>No tracking</p><p>One SQL statement</p><p>Huge performance improvement.</p>','Introduced in EF Core 7.
Old way:
Loads every row into memory.
ExecuteUpdate:
Generated SQL:
Advantages:
No entity loading
No tracking
One SQL statement
Huge performance improvement.',3);
INSERT INTO lessons VALUES ('m3-l8','m3',6,'Bulk Updates','<p>Developers often confuse Bulk Updates with ExecuteUpdate.</p><p>ExecuteUpdate</p><figure><img loading="lazy" src="./assets/0b9d0a0d0a3facf2c5.png" alt="Example or diagram from the original study notes"></figure><p>Bulk Update</p><p>Different values for each row.</p><p>Example:</p><figure><img loading="lazy" src="./assets/beb2788eb941f78877.png" alt="Example or diagram from the original study notes"></figure><p>This usually requires specialized libraries such as EFCore.BulkExtensions or database-specific bulk operations because EF Core does not natively provide full bulk insert/update/delete APIs for per-row values.</p><p>Common interview point:</p><p>ExecuteUpdate is set-based. Bulk libraries are designed for efficiently processing large collections with different values per row.</p>','Developers often confuse Bulk Updates with ExecuteUpdate.
ExecuteUpdate
Bulk Update
Different values for each row.
Example:
This usually requires specialized libraries such as EFCore.BulkExtensions or database-specific bulk operations because EF Core does not natively provide full bulk insert/update/delete APIs for per-row values.
Common interview point:
ExecuteUpdate is set-based. Bulk libraries are designed for efficiently processing large collections with different values per row.',2);
INSERT INTO lessons VALUES ('m3-l9','m3',7,'Transactions','<p>By default:</p><p>One SaveChanges()</p><p>↓</p><p>One transaction</p><figure><img loading="lazy" src="./assets/1c0c8a01ad19552c5d.png" alt="Example or diagram from the original study notes"></figure><p>Automatic.</p><p>Multiple SaveChanges()</p><p>Need manual transaction.</p><figure><img loading="lazy" src="./assets/8a01431028636e9d34.png" alt="Example or diagram from the original study notes"></figure><p>Why?</p><p>To guarantee:</p><p>Atomicity</p><p>Either:</p><p>Everything succeeds</p><p>or</p><p>Everything rolls back.</p>','By default:
One SaveChanges()
↓
One transaction
Automatic.
Multiple SaveChanges()
Need manual transaction.
Why?
To guarantee:
Atomicity
Either:
Everything succeeds
or
Everything rolls back.',2);
INSERT INTO lessons VALUES ('m3-l10','m3',8,'Optimistic Concurrency','<p>Suppose:</p><p>User A loads Customer.</p><p>User B loads Customer.</p><p>Both edit.</p><p>Who wins?</p><p>Without concurrency:</p><p>Last save overwrites first.</p><p>Bad.</p><p>Use RowVersion.</p><figure><img loading="lazy" src="./assets/a6fb8fa207beae6d80.png" alt="Example or diagram from the original study notes"></figure><p>Configuration:</p><figure><img loading="lazy" src="./assets/80b3668eebb92aa02f.png" alt="Example or diagram from the original study notes"></figure><p>SQL:</p><figure><img loading="lazy" src="./assets/8c031573c3dcb9e68d.png" alt="Example or diagram from the original study notes"></figure><p>If another user already changed the row:</p><figure><img loading="lazy" src="./assets/372d387ee4b8a12660.png" alt="Example or diagram from the original study notes"></figure><p>EF throws:</p><figure><img loading="lazy" src="./assets/74549a68565ee90088.png" alt="Example or diagram from the original study notes"></figure><p>You can then:</p><p>Reload data</p><p>Merge changes</p><p>Ask the user to retry</p><p>Why optimistic?</p><p>Because collisions are rare.</p><p>It doesn&#x27;t lock rows.</p><p>Higher scalability.</p>','Suppose:
User A loads Customer.
User B loads Customer.
Both edit.
Who wins?
Without concurrency:
Last save overwrites first.
Bad.
Use RowVersion.
Configuration:
SQL:
If another user already changed the row:
EF throws:
You can then:
Reload data
Merge changes
Ask the user to retry
Why optimistic?
Because collisions are rare.
It doesn''t lock rows.
Higher scalability.',5);
INSERT INTO lessons VALUES ('m3-l11','m3',9,'Migration Strategy','<p>A good migration strategy keeps database schema changes safe, repeatable, and version-controlled.</p><p>Basic workflow:</p><p>Update your entity classes.</p><p>Create a migration:</p><figure><img loading="lazy" src="./assets/9eb50ea53b63b4d21d.png" alt="Example or diagram from the original study notes"></figure><p>Review the generated migration code before applying it.</p><p>Apply it:</p><figure><img loading="lazy" src="./assets/4d0f4f3b752e26ca2f.png" alt="Example or diagram from the original study notes"></figure><p>For production environments:</p><p>Store migrations in source control.</p><p>Review generated SQL for destructive changes.</p><p>Use automated deployment pipelines.</p><p>Back up databases before major schema changes.</p><p>Avoid manual database changes that bypass migrations.</p><p>For teams:</p><p>Create small, focused migrations.</p><p>Resolve migration conflicts during code reviews.</p><p>Keep one migration per logical schema change.</p><p>A common interview question is whether to call Database.Migrate() automatically on application startup. While it can be convenient for development, many production teams prefer applying migrations as part of a controlled deployment process to reduce operational risk.</p>','A good migration strategy keeps database schema changes safe, repeatable, and version-controlled.
Basic workflow:
Update your entity classes.
Create a migration:
Review the generated migration code before applying it.
Apply it:
For production environments:
Store migrations in source control.
Review generated SQL for destructive changes.
Use automated deployment pipelines.
Back up databases before major schema changes.
Avoid manual database changes that bypass migrations.
For teams:
Create small, focused migrations.
Resolve migration conflicts during code reviews.
Keep one migration per logical schema change.
A common interview question is whether to call Database.Migrate() automatically on application startup. While it can be convenient for development, many production teams prefer applying migrations as part of a controlled deployment process to reduce operational risk.',3);
INSERT INTO lessons VALUES ('m3-l12','m3',10,'Repository Pattern','<p>One of the most debated interview topics.</p><p>Traditional Repository:</p><figure><img loading="lazy" src="./assets/12e2932d31154e4b85.png" alt="Example or diagram from the original study notes"></figure><p>Implementation:</p><figure><img loading="lazy" src="./assets/fb7f0959c3f362897f.png" alt="Example or diagram from the original study notes"></figure><p>Advantages</p><p>Abstracts data access.</p><p>Easier to mock in some testing scenarios.</p><p>Can encapsulate complex queries.</p><p>Keeps business logic separate from persistence details.</p><p>Drawbacks</p><p>DbContext already implements many Repository and Unit of Work responsibilities. Creating a generic repository that simply wraps methods like Add, Update, Remove, and Find often adds unnecessary abstraction without providing additional value.</p><p>Modern recommendation</p><p>Many modern ASP.NET Core applications inject DbContext directly into services:</p><figure><img loading="lazy" src="./assets/025363d4782ad4f2b5.png" alt="Example or diagram from the original study notes"></figure><p>If query logic becomes complex or is reused across multiple services, consider using a dedicated repository for that aggregate or adopting patterns such as the Specification pattern instead of a generic repository.</p><p>Senior/Lead Interview Tips</p><p>Interviewers often ask for best practices rather than just definitions. Strong answers typically include guidance such as:</p><p>Use AsNoTracking() for read-only API endpoints.</p><p>Avoid Lazy Loading in high-performance applications to prevent N+1 queries.</p><p>Use AsSplitQuery() when multiple collection Includes could create large Cartesian products.</p><p>Consider compiled queries only for hot paths executed very frequently.</p><p>Prefer ExecuteUpdate() and ExecuteDelete() for set-based modifications that don&#x27;t require loading entities.</p><p>Protect concurrent updates with optimistic concurrency using a RowVersion or concurrency token.</p><p>Keep EF Core migrations under source control and deploy them in a controlled manner.</p><p>Don&#x27;t introduce a generic repository unless it provides meaningful value beyond what DbContext already offers.</p><p>Being able to explain why you would choose one approach over another is often what distinguishes a Lead Developer candidate from someone who only knows the APIs.</p>','One of the most debated interview topics.
Traditional Repository:
Implementation:
Advantages
Abstracts data access.
Easier to mock in some testing scenarios.
Can encapsulate complex queries.
Keeps business logic separate from persistence details.
Drawbacks
DbContext already implements many Repository and Unit of Work responsibilities. Creating a generic repository that simply wraps methods like Add, Update, Remove, and Find often adds unnecessary abstraction without providing additional value.
Modern recommendation
Many modern ASP.NET Core applications inject DbContext directly into services:
If query logic becomes complex or is reused across multiple services, consider using a dedicated repository for that aggregate or adopting patterns such as the Specification pattern instead of a generic repository.
Senior/Lead Interview Tips
Interviewers often ask for best practices rather than just definitions. Strong answers typically include guidance such as:
Use AsNoTracking() for read-only API endpoints.
Avoid Lazy Loading in high-performance applications to prevent N+1 queries.
Use AsSplitQuery() when multiple collection Includes could create large Cartesian products.
Consider compiled queries only for hot paths executed very frequently.
Prefer ExecuteUpdate() and ExecuteDelete() for set-based modifications that don''t require loading entities.
Protect concurrent updates with optimistic concurrency using a RowVersion or concurrency token.
Keep EF Core migrations under source control and deploy them in a controlled manner.
Don''t introduce a generic repository unless it provides meaningful value beyond what DbContext already offers.
Being able to explain why you would choose one approach over another is often what distinguishes a Lead Developer candidate from someone who only knows the APIs.',5);
INSERT INTO modules VALUES ('m4',3,'SQL Server','Queries, transactions, indexes and query optimization','database','4-SQL(1).docx');
INSERT INTO lessons VALUES ('m4-l2','m4',0,'SQL (Very Common)','<p>These topics are among the most common SQL Server interview questions for Senior and Lead .NET developers. Interviewers usually expect you to understand how SQL works internally, not just write queries.</p>','These topics are among the most common SQL Server interview questions for Senior and Lead .NET developers. Interviewers usually expect you to understand how SQL works internally, not just write queries.',2);
INSERT INTO lessons VALUES ('m4-l3','m4',1,'Indexes','<p>An index is a data structure that helps SQL Server find rows much faster without scanning the entire table.</p><p>Think of it like the index at the end of a book.</p><p>Without an index:</p><figure><img loading="lazy" src="./assets/34f75fa5c679ba645a.png" alt="Example or diagram from the original study notes"></figure><p>With an index:</p><figure><img loading="lazy" src="./assets/f7563e8ca43796b257.png" alt="Example or diagram from the original study notes"></figure><p>Why indexes matter</p><p>Imagine this query:</p><figure><img loading="lazy" src="./assets/ec0c1418f242d26056.png" alt="Example or diagram from the original study notes"></figure><p>If Email has no index:</p><p>SQL scans every row.</p><p>O(n)</p><p>If Email has an index:</p><figure><img loading="lazy" src="./assets/c392f654cb0923e82a.png" alt="Example or diagram from the original study notes"></figure><p>SQL jumps directly to the matching row.</p><p>Advantages</p><p>Faster SELECT</p><p>Faster JOIN</p><p>Faster ORDER BY</p><p>Faster GROUP BY</p><p>Disadvantages</p><p>Indexes are not free.</p><p>Every INSERT, UPDATE, DELETE must update every affected index.</p><p>Too many indexes slow writes.</p><p>Interview question</p><p>When would you NOT create an index?</p><p>Answer:</p><p>Small tables</p><p>Frequently updated columns</p><p>Low-selectivity columns (Gender, IsActive)</p>','An index is a data structure that helps SQL Server find rows much faster without scanning the entire table.
Think of it like the index at the end of a book.
Without an index:
With an index:
Why indexes matter
Imagine this query:
If Email has no index:
SQL scans every row.
O(n)
If Email has an index:
SQL jumps directly to the matching row.
Advantages
Faster SELECT
Faster JOIN
Faster ORDER BY
Faster GROUP BY
Disadvantages
Indexes are not free.
Every INSERT, UPDATE, DELETE must update every affected index.
Too many indexes slow writes.
Interview question
When would you NOT create an index?
Answer:
Small tables
Frequently updated columns
Low-selectivity columns (Gender, IsActive)',5);
INSERT INTO lessons VALUES ('m4-l4','m4',2,'Clustered vs Nonclustered Index','<p>This is probably the most common SQL interview question.</p><p>Clustered Index</p><p>A clustered index determines the physical order of rows.</p><p>Imagine a dictionary.</p><p>Words are physically stored alphabetically.</p><figure><img loading="lazy" src="./assets/d6384877f42d192adf.png" alt="Example or diagram from the original study notes"></figure><p>That&#x27;s a clustered index.</p><p>Only ONE clustered index per table.</p><p>Usually on the Primary Key.</p><figure><img loading="lazy" src="./assets/6f63c84d0bc6270d67.png" alt="Example or diagram from the original study notes"></figure><p>Nonclustered Index</p><p>A nonclustered index is separate from the table.</p><p>Think of:</p><p>Book Index</p><figure><img loading="lazy" src="./assets/25c7af4d11584a5f06.png" alt="Example or diagram from the original study notes"></figure><p>The book itself isn&#x27;t reordered.</p><p>The index simply points to the location.</p><p>A table can have many nonclustered indexes.</p><p>Example</p><figure><img loading="lazy" src="./assets/53432bbb2bb033af87.png" alt="Example or diagram from the original study notes"></figure><p>Interview question</p><p>Why only one clustered index?</p><p>Because a table can only have one physical order.</p>','This is probably the most common SQL interview question.
Clustered Index
A clustered index determines the physical order of rows.
Imagine a dictionary.
Words are physically stored alphabetically.
That''s a clustered index.
Only ONE clustered index per table.
Usually on the Primary Key.
Nonclustered Index
A nonclustered index is separate from the table.
Think of:
Book Index
The book itself isn''t reordered.
The index simply points to the location.
A table can have many nonclustered indexes.
Example
Interview question
Why only one clustered index?
Because a table can only have one physical order.',5);
INSERT INTO lessons VALUES ('m4-l5','m4',3,'Deadlocks','<p>A deadlock happens when two transactions wait for each other forever.</p><p>Example</p><p>Transaction A</p><figure><img loading="lazy" src="./assets/4967609c044635ac03.png" alt="Example or diagram from the original study notes"></figure><p>Locks Customers.</p><p>Transaction B</p><figure><img loading="lazy" src="./assets/2fdb86c1cc6ebcdd10.png" alt="Example or diagram from the original study notes"></figure><p>Locks Orders.</p><p>Then</p><p>Transaction A</p><figure><img loading="lazy" src="./assets/f16ec941d739716c3c.png" alt="Example or diagram from the original study notes"></figure><p>Waits.</p><p>Transaction B</p><figure><img loading="lazy" src="./assets/fc8104f021a8a4bc74.png" alt="Example or diagram from the original study notes"></figure><p>Also waits.</p><figure><img loading="lazy" src="./assets/a561657855b54b93f6.png" alt="Example or diagram from the original study notes"></figure><p>Deadlock.</p><p>SQL Server chooses one transaction as the victim.</p><p>Error:</p><figure><img loading="lazy" src="./assets/0d0fbd489e66920bdf.png" alt="Example or diagram from the original study notes"></figure><p>How to avoid deadlocks</p><p>Always lock tables in the same order.</p><p>Good:</p><figure><img loading="lazy" src="./assets/0720b7f4a5de085701.png" alt="Example or diagram from the original study notes"></figure><p>Never</p><figure><img loading="lazy" src="./assets/ab91c2539bc3001725.png" alt="Example or diagram from the original study notes"></figure><p>Keep transactions short.</p><p>Use indexes.</p><p>Avoid user interaction inside transactions.</p><p>Interview question</p><p>Difference between blocking and deadlock?</p><p>Blocking</p><figure><img loading="lazy" src="./assets/7cf30e25a67f31622a.png" alt="Example or diagram from the original study notes"></figure><p>Deadlock</p><figure><img loading="lazy" src="./assets/e9756300864c43d086.png" alt="Example or diagram from the original study notes"></figure><p>One transaction is killed.</p>','A deadlock happens when two transactions wait for each other forever.
Example
Transaction A
Locks Customers.
Transaction B
Locks Orders.
Then
Transaction A
Waits.
Transaction B
Also waits.
Deadlock.
SQL Server chooses one transaction as the victim.
Error:
How to avoid deadlocks
Always lock tables in the same order.
Good:
Never
Keep transactions short.
Use indexes.
Avoid user interaction inside transactions.
Interview question
Difference between blocking and deadlock?
Blocking
Deadlock
One transaction is killed.',10);
INSERT INTO lessons VALUES ('m4-l6','m4',4,'Isolation Levels','<p>Isolation determines how transactions see each other&#x27;s data.</p><p>The higher the isolation, the fewer concurrency problems—but usually the more locking.</p><div class="tablewrap"><table><tr><td>Isolation Level</td><td>Dirty Read</td><td>Non-repeatable Read</td><td>Phantom Read</td></tr><tr><td>Read Uncommitted</td><td>✔</td><td>✔</td><td>✔</td></tr><tr><td>Read Committed</td><td>✘</td><td>✔</td><td>✔</td></tr><tr><td>Repeatable Read</td><td>✘</td><td>✘</td><td>✔</td></tr><tr><td>Serializable</td><td>✘</td><td>✘</td><td>✘</td></tr><tr><td>Snapshot</td><td>✘</td><td>✘</td><td>✘</td></tr></table></div><p>Read Uncommitted</p><p>Fastest.</p><p>Allows dirty reads.</p><figure><img loading="lazy" src="./assets/025520be0b78dd3b28.png" alt="Example or diagram from the original study notes"></figure><p>Dirty read</p><p>Transaction A</p><figure><img loading="lazy" src="./assets/3c9b4e050d236031d3.png" alt="Example or diagram from the original study notes"></figure><p>Not committed.</p><p>Transaction B</p><p>Reads it.</p><p>If A rolls back,</p><p>B read invalid data.</p><p>Read Committed</p><p>Default SQL Server isolation.</p><p>Cannot read uncommitted data.</p><p>Most applications use this.</p><p>Repeatable Read</p><p>Guarantees that rows already read cannot change during the transaction.</p><p>Serializable</p><p>Highest locking level.</p><p>Prevents inserts between reads.</p><p>Safest.</p><p>Slowest.</p><p>Snapshot</p><p>Uses row versioning instead of locks.</p><p>Great for high concurrency.</p><p>Interview question</p><p>Which isolation level is SQL Server&#x27;s default?</p><p>Read Committed.</p>','Isolation determines how transactions see each other''s data.
The higher the isolation, the fewer concurrency problems—but usually the more locking.
Isolation Level | Dirty Read | Non-repeatable Read | Phantom Read
Read Uncommitted | ✔ | ✔ | ✔
Read Committed | ✘ | ✔ | ✔
Repeatable Read | ✘ | ✘ | ✔
Serializable | ✘ | ✘ | ✘
Snapshot | ✘ | ✘ | ✘
Read Uncommitted
Fastest.
Allows dirty reads.
Dirty read
Transaction A
Not committed.
Transaction B
Reads it.
If A rolls back,
B read invalid data.
Read Committed
Default SQL Server isolation.
Cannot read uncommitted data.
Most applications use this.
Repeatable Read
Guarantees that rows already read cannot change during the transaction.
Serializable
Highest locking level.
Prevents inserts between reads.
Safest.
Slowest.
Snapshot
Uses row versioning instead of locks.
Great for high concurrency.
Interview question
Which isolation level is SQL Server''s default?
Read Committed.',3);
INSERT INTO lessons VALUES ('m4-l7','m4',5,'Execution Plans','<p>Execution Plans show how SQL Server executes a query.</p><p>They reveal:</p><p>Table Scan</p><p>Index Scan</p><p>Index Seek</p><p>Nested Loop</p><p>Merge Join</p><p>Hash Match</p><p>Sort</p><p>Key Lookup</p><p>Example</p><figure><img loading="lazy" src="./assets/af96d794e96d2ea119.png" alt="Example or diagram from the original study notes"></figure><p>Bad execution plan</p><figure><img loading="lazy" src="./assets/e53f53158161db5be4.png" alt="Example or diagram from the original study notes"></figure><p>Reads entire table.</p><p>Good plan</p><figure><img loading="lazy" src="./assets/cc217aa1cbd0f2fb40.png" alt="Example or diagram from the original study notes"></figure><p>Reads one row.</p><p>Interview question</p><p>Difference between Index Scan and Index Seek?</p><p>Index Seek</p><p>Reads only needed rows.</p><p>Index Scan</p><p>Reads the entire index.</p><p>Things to watch for</p><p>Table Scan</p><p>Missing indexes</p><p>Key Lookups</p><p>Sort operators</p><p>High-cost operations</p>','Execution Plans show how SQL Server executes a query.
They reveal:
Table Scan
Index Scan
Index Seek
Nested Loop
Merge Join
Hash Match
Sort
Key Lookup
Example
Bad execution plan
Reads entire table.
Good plan
Reads one row.
Interview question
Difference between Index Scan and Index Seek?
Index Seek
Reads only needed rows.
Index Scan
Reads the entire index.
Things to watch for
Table Scan
Missing indexes
Key Lookups
Sort operators
High-cost operations',3);
INSERT INTO lessons VALUES ('m4-l8','m4',6,'CTE (Common Table Expression)','<p>A CTE is a temporary named result set.</p><figure><img loading="lazy" src="./assets/74e450d6f0078c8830.png" alt="Example or diagram from the original study notes"></figure><p>Benefits</p><p>Cleaner code.</p><p>Reusable.</p><p>Supports recursion.</p><p>Recursive example</p><figure><img loading="lazy" src="./assets/e97155ff9f41513db7.png" alt="Example or diagram from the original study notes"></figure><p>Perfect for organizational charts.</p><p>Interview question</p><p>Difference between a CTE and a temp table?</p><p>CTE</p><p>Exists only during one statement.</p><p>Doesn&#x27;t store data physically.</p><p>Temp table</p><figure><img loading="lazy" src="./assets/73090556ec234c9552.png" alt="Example or diagram from the original study notes"></figure><p>Stored in tempdb.</p><p>Reusable.</p><p>Can be indexed.</p>','A CTE is a temporary named result set.
Benefits
Cleaner code.
Reusable.
Supports recursion.
Recursive example
Perfect for organizational charts.
Interview question
Difference between a CTE and a temp table?
CTE
Exists only during one statement.
Doesn''t store data physically.
Temp table
Stored in tempdb.
Reusable.
Can be indexed.',3);
INSERT INTO lessons VALUES ('m4-l9','m4',7,'Window Functions','<p>Window functions perform calculations across related rows without collapsing them like GROUP BY.</p><p>Examples:</p><figure><img loading="lazy" src="./assets/9c25a6badbdb74288d.png" alt="Example or diagram from the original study notes"></figure><p>ROW_NUMBER</p><figure><img loading="lazy" src="./assets/84ef98ef16af1bc874.png" alt="Example or diagram from the original study notes"></figure><p>Produces</p><figure><img loading="lazy" src="./assets/f1a07ed2e21dcb47e6.png" alt="Example or diagram from the original study notes"></figure><p>Running total</p><figure><img loading="lazy" src="./assets/9821696363acdf8312.png" alt="Example or diagram from the original study notes"></figure><p>Interview question</p><p>Difference between RANK() and DENSE_RANK()?</p><p>Example salaries:</p><figure><img loading="lazy" src="./assets/a86c066489a0edc494.png" alt="Example or diagram from the original study notes"></figure><p>RANK()</p><figure><img loading="lazy" src="./assets/e9b43346a8137cff41.png" alt="Example or diagram from the original study notes"></figure><p>DENSE_RANK()</p><figure><img loading="lazy" src="./assets/f3d9e59bb10dbceb83.png" alt="Example or diagram from the original study notes"></figure>','Window functions perform calculations across related rows without collapsing them like GROUP BY.
Examples:
ROW_NUMBER
Produces
Running total
Interview question
Difference between RANK() and DENSE_RANK()?
Example salaries:
RANK()
DENSE_RANK()',7);
INSERT INTO lessons VALUES ('m4-l10','m4',8,'MERGE','<p>MERGE combines INSERT, UPDATE, and DELETE into a single statement.</p><p>Example:</p><figure><img loading="lazy" src="./assets/3cdb773d83de2b83c5.png" alt="Example or diagram from the original study notes"></figure><p>Useful for:</p><p>Synchronizing tables</p><p>ETL processes</p><p>Data warehouse loads</p><p>Be aware that MERGE has had correctness and concurrency issues in some versions of SQL Server. Many teams prefer separate INSERT, UPDATE, and DELETE statements inside a transaction for critical workloads.</p><p>Interview question</p><p>When would you avoid MERGE?</p><p>High-concurrency systems where known MERGE issues could occur.</p><p>Complex synchronization logic that&#x27;s easier to understand and maintain with separate statements.</p>','MERGE combines INSERT, UPDATE, and DELETE into a single statement.
Example:
Useful for:
Synchronizing tables
ETL processes
Data warehouse loads
Be aware that MERGE has had correctness and concurrency issues in some versions of SQL Server. Many teams prefer separate INSERT, UPDATE, and DELETE statements inside a transaction for critical workloads.
Interview question
When would you avoid MERGE?
High-concurrency systems where known MERGE issues could occur.
Complex synchronization logic that''s easier to understand and maintain with separate statements.',2);
INSERT INTO lessons VALUES ('m4-l11','m4',9,'Stored Procedures','<p>A stored procedure is a precompiled set of SQL statements stored in the database.</p><p>Example:</p><figure><img loading="lazy" src="./assets/7730e5b51867e2b0b1.png" alt="Example or diagram from the original study notes"></figure><p>Execute it:</p><figure><img loading="lazy" src="./assets/10afc7afc19b8e8018.png" alt="Example or diagram from the original study notes"></figure><p>Advantages</p><p>Reusable business logic</p><p>Can reduce network traffic</p><p>Supports parameters and output parameters</p><p>Easier to grant permissions without exposing tables directly</p><p>Execution plans are cached, which can improve performance</p><p>Potential drawbacks</p><p>Business logic split between the application and the database can be harder to maintain.</p><p>Poorly written procedures can suffer from issues such as parameter sniffing.</p><p>Example of an output parameter:</p><figure><img loading="lazy" src="./assets/dad4c0bbd473dd5afc.png" alt="Example or diagram from the original study notes"></figure><p>Senior .NET Interview Tips</p><p>For a Senior or Lead .NET Developer interview, don&#x27;t just define these concepts—explain how you&#x27;ve used them in real projects. For example:</p><p>Indexes: &quot;I analyzed execution plans to identify table scans and added covering indexes to reduce API response times.&quot;</p><p>Deadlocks: &quot;I resolved deadlocks by enforcing a consistent table access order and shortening transaction scopes.&quot;</p><p>Execution Plans: &quot;I used Actual Execution Plans to find expensive key lookups and eliminate them with appropriate indexes.&quot;</p><p>Isolation Levels: &quot;For reporting queries, I used snapshot isolation to reduce blocking while maintaining consistent reads.&quot;</p><p>Window Functions: &quot;I used ROW_NUMBER() for server-side pagination and LAG() to compare values with previous rows.&quot;</p><p>Stored Procedures: &quot;I use stored procedures for complex reporting or batch operations, while keeping most business logic in the application layer for maintainability.&quot;</p><p>Being able to explain what the feature is, when to use it, its trade-offs, and a real-world example is usually what distinguishes senior-level candidates.</p>','A stored procedure is a precompiled set of SQL statements stored in the database.
Example:
Execute it:
Advantages
Reusable business logic
Can reduce network traffic
Supports parameters and output parameters
Easier to grant permissions without exposing tables directly
Execution plans are cached, which can improve performance
Potential drawbacks
Business logic split between the application and the database can be harder to maintain.
Poorly written procedures can suffer from issues such as parameter sniffing.
Example of an output parameter:
Senior .NET Interview Tips
For a Senior or Lead .NET Developer interview, don''t just define these concepts—explain how you''ve used them in real projects. For example:
Indexes: "I analyzed execution plans to identify table scans and added covering indexes to reduce API response times."
Deadlocks: "I resolved deadlocks by enforcing a consistent table access order and shortening transaction scopes."
Execution Plans: "I used Actual Execution Plans to find expensive key lookups and eliminate them with appropriate indexes."
Isolation Levels: "For reporting queries, I used snapshot isolation to reduce blocking while maintaining consistent reads."
Window Functions: "I used ROW_NUMBER() for server-side pagination and LAG() to compare values with previous rows."
Stored Procedures: "I use stored procedures for complex reporting or batch operations, while keeping most business logic in the application layer for maintainability."
Being able to explain what the feature is, when to use it, its trade-offs, and a real-world example is usually what distinguishes senior-level candidates.',4);
INSERT INTO modules VALUES ('m5',4,'LINQ Coding','Practical collection and data transformations','filter','5-LINQ Coding(1).docx');
INSERT INTO lessons VALUES ('m5-l2','m5',0,'LINQ Coding','<p>These are among the most common LINQ coding questions in .NET interviews. I&#x27;ll explain the concept, provide a LINQ solution, discuss complexity, and mention what interviewers are typically looking for.</p><p>Sample Model</p><p>Let&#x27;s assume these classes:</p><figure><img loading="lazy" src="./assets/c07830ec564eadd865.png" alt="Example or diagram from the original study notes"></figure>','These are among the most common LINQ coding questions in .NET interviews. I''ll explain the concept, provide a LINQ solution, discuss complexity, and mention what interviewers are typically looking for.
Sample Model
Let''s assume these classes:',2);
INSERT INTO lessons VALUES ('m5-l3','m5',1,'Find Duplicate Emails','<p>Suppose:</p><figure><img loading="lazy" src="./assets/74b942942d47919ecd.png" alt="Example or diagram from the original study notes"></figure><p>Solution</p><figure><img loading="lazy" src="./assets/d565ebc3f2934d84e8.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/9046d50847aa5327a2.png" alt="Example or diagram from the original study notes"></figure><p>Alternative (return all duplicated customers)</p><figure><img loading="lazy" src="./assets/503e25af12709fef49.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/1de70d78009df83664.png" alt="Example or diagram from the original study notes"></figure><p>Complexity</p><p>Grouping:</p><p>O(n)</p><p>Very efficient.</p><p>Interview Follow-up</p><p>They may ask:</p><p>How would you detect duplicates without LINQ?</p><p>Answer:</p><figure><img loading="lazy" src="./assets/750283821cb1e71d59.png" alt="Example or diagram from the original study notes"></figure>','Suppose:
Solution
Output
Alternative (return all duplicated customers)
Output
Complexity
Grouping:
O(n)
Very efficient.
Interview Follow-up
They may ask:
How would you detect duplicates without LINQ?
Answer:',6);
INSERT INTO lessons VALUES ('m5-l4','m5',2,'Highest Salary by Department','<p>Example</p><figure><img loading="lazy" src="./assets/b2220df35441d6e0ce.png" alt="Example or diagram from the original study notes"></figure><p>Solution 1</p><figure><img loading="lazy" src="./assets/75bb2eaa82460e8219.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/025e90719db7ab986f.png" alt="Example or diagram from the original study notes"></figure><p>Solution 2 (Return Employee)</p><p>Usually interviewers prefer this one.</p><figure><img loading="lazy" src="./assets/5b943b486b69f5f455.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/c7fe44cda01b514eaa.png" alt="Example or diagram from the original study notes"></figure><p>Even Better (.NET 6+)</p><figure><img loading="lazy" src="./assets/574aef68cf2dd1e235.png" alt="Example or diagram from the original study notes"></figure><p>Very clean.</p>','Example
Solution 1
Output
Solution 2 (Return Employee)
Usually interviewers prefer this one.
Output
Even Better (.NET 6+)
Very clean.',6);
INSERT INTO lessons VALUES ('m5-l5','m5',3,'Top 5 Customers','<p>Suppose</p><figure><img loading="lazy" src="./assets/9d16bda0d67070f887.png" alt="Example or diagram from the original study notes"></figure><p>represents total purchases.</p><p>Solution</p><figure><img loading="lazy" src="./assets/8d2175d7a012c469db.png" alt="Example or diagram from the original study notes"></figure><p>Simple.</p><p>If multiple criteria exist:</p><figure><img loading="lazy" src="./assets/08ceae7911afc064af.png" alt="Example or diagram from the original study notes"></figure><p>SQL Equivalent</p><figure><img loading="lazy" src="./assets/89b9579cd8a2857cc2.png" alt="Example or diagram from the original study notes"></figure><p>Complexity</p><p>Sorting</p><p>O(n log n)</p>','Suppose
represents total purchases.
Solution
Simple.
If multiple criteria exist:
SQL Equivalent
Complexity
Sorting
O(n log n)',4);
INSERT INTO lessons VALUES ('m5-l6','m5',4,'Remove Duplicates','<p>Suppose</p><figure><img loading="lazy" src="./assets/395ebb93564c8fc3ac.png" alt="Example or diagram from the original study notes"></figure><p>Solution</p><figure><img loading="lazy" src="./assets/364acfaa692959a3b1.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/3bceb8c7649a33d7b5.png" alt="Example or diagram from the original study notes"></figure><p>Objects</p><p>Suppose</p><figure><img loading="lazy" src="./assets/9fb817c671978daf6c.png" alt="Example or diagram from the original study notes"></figure><p>Instead of integers.</p><p>.NET 6+</p><figure><img loading="lazy" src="./assets/a68641139c0972518a.png" alt="Example or diagram from the original study notes"></figure><p>This keeps the first customer for each email.</p><p>Without DistinctBy</p><figure><img loading="lazy" src="./assets/15c5133f79a65f258b.png" alt="Example or diagram from the original study notes"></figure><p>Interview Question</p><p>Why doesn&#x27;t this work?</p><figure><img loading="lazy" src="./assets/9724617c39bc128623.png" alt="Example or diagram from the original study notes"></figure><p>Answer:</p><p>Because Distinct() compares object equality. For reference types, two different instances are different unless:</p><p>Equals() and GetHashCode() are overridden,</p><p>the type implements IEquatable&lt;T&gt;, or</p><p>it&#x27;s a record, which has value-based equality by default.</p>','Suppose
Solution
Output
Objects
Suppose
Instead of integers.
.NET 6+
This keeps the first customer for each email.
Without DistinctBy
Interview Question
Why doesn''t this work?
Answer:
Because Distinct() compares object equality. For reference types, two different instances are different unless:
Equals() and GetHashCode() are overridden,
the type implements IEquatable<T>, or
it''s a record, which has value-based equality by default.',7);
INSERT INTO lessons VALUES ('m5-l7','m5',5,'Group by Month','<p>Suppose</p><figure><img loading="lazy" src="./assets/8a83bfa5da6b5b872b.png" alt="Example or diagram from the original study notes"></figure><p>contains signup date.</p><p>Example</p><figure><img loading="lazy" src="./assets/aab16e76c8317452db.png" alt="Example or diagram from the original study notes"></figure><p>Solution</p><figure><img loading="lazy" src="./assets/aebd4e49bc1f99c230.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/f3a1630d03450979c0.png" alt="Example or diagram from the original study notes"></figure><p>Group by Month Name</p><figure><img loading="lazy" src="./assets/4fa5176f1deab317c5.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/6f15045e8aa21cda2d.png" alt="Example or diagram from the original study notes"></figure><p>Be aware that grouping only by month name combines data from different years (e.g., January 2025 and January 2026). Grouping by both year and month avoids that issue.</p><p>Common LINQ Methods You Should Know</p><div class="tablewrap"><table><tr><td>Method</td><td>Purpose</td><td>Example</td></tr><tr><td>Where()</td><td>Filter</td><td>Where(x =&gt; x.Age &gt; 18)</td></tr><tr><td>Select()</td><td>Project</td><td>Select(x =&gt; x.Name)</td></tr><tr><td>SelectMany()</td><td>Flatten collections</td><td>SelectMany(x =&gt; x.Orders)</td></tr><tr><td>GroupBy()</td><td>Group data</td><td>GroupBy(x =&gt; x.Department)</td></tr><tr><td>OrderBy()</td><td>Ascending sort</td><td>OrderBy(x =&gt; x.Name)</td></tr><tr><td>OrderByDescending()</td><td>Descending sort</td><td>OrderByDescending(x =&gt; x.Salary)</td></tr><tr><td>ThenBy()</td><td>Secondary sort</td><td>ThenBy(x =&gt; x.Name)</td></tr><tr><td>Distinct()</td><td>Remove duplicates</td><td>Distinct()</td></tr><tr><td>DistinctBy()</td><td>Remove duplicates by key</td><td>DistinctBy(x =&gt; x.Email)</td></tr><tr><td>Take()</td><td>First N items</td><td>Take(5)</td></tr><tr><td>Skip()</td><td>Skip N items</td><td>Skip(10)</td></tr><tr><td>Any()</td><td>At least one match</td><td>Any(x =&gt; x.IsActive)</td></tr><tr><td>All()</td><td>All match</td><td>All(x =&gt; x.IsActive)</td></tr><tr><td>Count()</td><td>Count items</td><td>Count()</td></tr><tr><td>Sum()</td><td>Sum values</td><td>Sum(x =&gt; x.Price)</td></tr><tr><td>Average()</td><td>Average value</td><td>Average(x =&gt; x.Price)</td></tr><tr><td>Min() / Max()</td><td>Minimum/maximum</td><td>Max(x =&gt; x.Salary)</td></tr><tr><td>First()</td><td>First item</td><td>First()</td></tr><tr><td>FirstOrDefault()</td><td>First or null/default</td><td>FirstOrDefault()</td></tr><tr><td>Single()</td><td>Exactly one item</td><td>Single()</td></tr><tr><td>SingleOrDefault()</td><td>Zero or one item</td><td>SingleOrDefault()</td></tr><tr><td>ToDictionary()</td><td>Create a dictionary</td><td>ToDictionary(x =&gt; x.Id)</td></tr><tr><td>ToLookup()</td><td>Create a lookup</td><td>ToLookup(x =&gt; x.Department)</td></tr></table></div><p>Interview Tips</p><p>For senior .NET roles, interviewers often go beyond writing the LINQ query. They may ask:</p><p>How does GroupBy work internally? It builds groups using a hash-based lookup, giving an average time complexity of O(n).</p><p>When does a LINQ query execute? Most LINQ operators use deferred execution. The query isn&#x27;t executed until you enumerate it (e.g., with foreach, ToList(), First(), or Count()). Methods like ToList(), ToArray(), and ToDictionary() force immediate execution.</p><p>What&#x27;s the difference between IEnumerable&lt;T&gt; and IQueryable&lt;T&gt;? IEnumerable&lt;T&gt; executes in memory, while IQueryable&lt;T&gt; builds an expression tree that providers like Entity Framework translate into SQL.</p><p>Can every LINQ method be translated to SQL by Entity Framework? No. Some methods or custom .NET functions can&#x27;t be translated and either throw an exception or require client-side evaluation, depending on the EF Core version.</p><p>How would you optimize a LINQ query over millions of rows? Push filtering and projection to the database, avoid premature ToList(), select only needed columns, paginate with Skip/Take, and ensure appropriate database indexes exist.</p><p>Being able to explain why your LINQ solution is efficient is often just as important as writing the code itself in a senior developer interview.</p>','Suppose
contains signup date.
Example
Solution
Output
Group by Month Name
Output
Be aware that grouping only by month name combines data from different years (e.g., January 2025 and January 2026). Grouping by both year and month avoids that issue.
Common LINQ Methods You Should Know
Method | Purpose | Example
Where() | Filter | Where(x => x.Age > 18)
Select() | Project | Select(x => x.Name)
SelectMany() | Flatten collections | SelectMany(x => x.Orders)
GroupBy() | Group data | GroupBy(x => x.Department)
OrderBy() | Ascending sort | OrderBy(x => x.Name)
OrderByDescending() | Descending sort | OrderByDescending(x => x.Salary)
ThenBy() | Secondary sort | ThenBy(x => x.Name)
Distinct() | Remove duplicates | Distinct()
DistinctBy() | Remove duplicates by key | DistinctBy(x => x.Email)
Take() | First N items | Take(5)
Skip() | Skip N items | Skip(10)
Any() | At least one match | Any(x => x.IsActive)
All() | All match | All(x => x.IsActive)
Count() | Count items | Count()
Sum() | Sum values | Sum(x => x.Price)
Average() | Average value | Average(x => x.Price)
Min() / Max() | Minimum/maximum | Max(x => x.Salary)
First() | First item | First()
FirstOrDefault() | First or null/default | FirstOrDefault()
Single() | Exactly one item | Single()
SingleOrDefault() | Zero or one item | SingleOrDefault()
ToDictionary() | Create a dictionary | ToDictionary(x => x.Id)
ToLookup() | Create a lookup | ToLookup(x => x.Department)
Interview Tips
For senior .NET roles, interviewers often go beyond writing the LINQ query. They may ask:
How does GroupBy work internally? It builds groups using a hash-based lookup, giving an average time complexity of O(n).
When does a LINQ query execute? Most LINQ operators use deferred execution. The query isn''t executed until you enumerate it (e.g., with foreach, ToList(), First(), or Count()). Methods like ToList(), ToArray(), and ToDictionary() force immediate execution.
What''s the difference between IEnumerable<T> and IQueryable<T>? IEnumerable<T> executes in memory, while IQueryable<T> builds an expression tree that providers like Entity Framework translate into SQL.
Can every LINQ method be translated to SQL by Entity Framework? No. Some methods or custom .NET functions can''t be translated and either throw an exception or require client-side evaluation, depending on the EF Core version.
How would you optimize a LINQ query over millions of rows? Push filtering and projection to the database, avoid premature ToList(), select only needed columns, paginate with Skip/Take, and ensure appropriate database indexes exist.
Being able to explain why your LINQ solution is efficient is often just as important as writing the code itself in a senior developer interview.',9);
INSERT INTO modules VALUES ('m6',5,'System Design','Scalable architecture and real-world design exercises','layers','6-System Design(1).docx');
INSERT INTO lessons VALUES ('m6-l2','m6',0,'System Design (Most Important)','<p>For a Lead .NET Developer interview (especially at companies like TransUnion, banks, or enterprise organizations), the System Design interview is usually the most important part. The interviewer wants to evaluate whether you can design scalable, resilient, secure, and maintainable systems—not whether you can memorize patterns.</p><p>Below are the topics you&#x27;re most likely to encounter.</p><p>How to Answer a System Design Interview</p><p>Whenever you&#x27;re asked to design a system, follow a consistent approach:</p><p>Gather requirements</p><p>Identify the main components</p><p>Design the APIs</p><p>Design the database</p><p>Explain communication between services</p><p>Discuss scalability</p><p>Discuss reliability</p><p>Discuss security</p><p>Discuss monitoring</p><p>Discuss trade-offs</p>','For a Lead .NET Developer interview (especially at companies like TransUnion, banks, or enterprise organizations), the System Design interview is usually the most important part. The interviewer wants to evaluate whether you can design scalable, resilient, secure, and maintainable systems—not whether you can memorize patterns.
Below are the topics you''re most likely to encounter.
How to Answer a System Design Interview
Whenever you''re asked to design a system, follow a consistent approach:
Gather requirements
Identify the main components
Design the APIs
Design the database
Explain communication between services
Discuss scalability
Discuss reliability
Discuss security
Discuss monitoring
Discuss trade-offs',2);
INSERT INTO lessons VALUES ('m6-l3','m6',1,'Example 1 – Banking API','<p>Imagine being asked:</p><p>Design a Banking API.</p><p>Typical operations:</p><p>Create Account</p><p>Transfer Money</p><p>Deposit</p><p>Withdraw</p><p>View Balance</p><p>Transaction History</p><p>Possible Architecture</p><figure><img loading="lazy" src="./assets/66785f087e68347062.png" alt="Example or diagram from the original study notes"></figure><p>Why Microservices?</p><p>Instead of one huge application:</p><figure><img loading="lazy" src="./assets/3f89d581ebdd72a8c1.png" alt="Example or diagram from the original study notes"></figure><p>Split responsibilities.</p><figure><img loading="lazy" src="./assets/67988e90dcec103f4d.png" alt="Example or diagram from the original study notes"></figure><p>Advantages</p><p>Independent deployment</p><p>Easier scaling</p><p>Better fault isolation</p><p>Smaller codebase</p><p>Interview question:</p><p>Why not a Monolith?</p><p>Answer:</p><p>Banking systems change frequently. Microservices allow independent deployments and scaling without affecting unrelated services.</p>','Imagine being asked:
Design a Banking API.
Typical operations:
Create Account
Transfer Money
Deposit
Withdraw
View Balance
Transaction History
Possible Architecture
Why Microservices?
Instead of one huge application:
Split responsibilities.
Advantages
Independent deployment
Easier scaling
Better fault isolation
Smaller codebase
Interview question:
Why not a Monolith?
Answer:
Banking systems change frequently. Microservices allow independent deployments and scaling without affecting unrelated services.',3);
INSERT INTO lessons VALUES ('m6-l4','m6',2,'Example Transfer Money','<figure><img loading="lazy" src="./assets/031bcf2af0e69474b7.png" alt="Example or diagram from the original study notes"></figure><p>Flow</p><figure><img loading="lazy" src="./assets/3491b8ded52c066232.png" alt="Example or diagram from the original study notes"></figure>','Flow',2);
INSERT INTO lessons VALUES ('m6-l5','m6',3,'API Gateway','<p>Usually the first component users hit.</p><p>Responsibilities:</p><p>Authentication</p><p>Authorization</p><p>Rate limiting</p><p>Logging</p><p>Routing</p><p>SSL termination</p><p>API aggregation</p><p>Without Gateway</p><figure><img loading="lazy" src="./assets/a22c7c45df4899e3c9.png" alt="Example or diagram from the original study notes"></figure><p>Client must know every endpoint.</p><p>With Gateway</p><figure><img loading="lazy" src="./assets/971f7c340620d59051.png" alt="Example or diagram from the original study notes"></figure><p>Popular gateways</p><p>YARP</p><p>Ocelot</p><p>Kong</p><p>Azure API Management</p>','Usually the first component users hit.
Responsibilities:
Authentication
Authorization
Rate limiting
Logging
Routing
SSL termination
API aggregation
Without Gateway
Client must know every endpoint.
With Gateway
Popular gateways
YARP
Ocelot
Kong
Azure API Management',2);
INSERT INTO lessons VALUES ('m6-l6','m6',4,'Microservices','<p>Each service owns:</p><p>Database</p><p>Business logic</p><p>APIs</p><p>Never share databases.</p><p>Bad</p><figure><img loading="lazy" src="./assets/7811b4107597c4ba8d.png" alt="Example or diagram from the original study notes"></figure><p>Good</p><figure><img loading="lazy" src="./assets/25f1a022b245bef40a.png" alt="Example or diagram from the original study notes"></figure><p>This avoids tight coupling.</p>','Each service owns:
Database
Business logic
APIs
Never share databases.
Bad
Good
This avoids tight coupling.',2);
INSERT INTO lessons VALUES ('m6-l7','m6',5,'Messaging','<p>Instead of synchronous calls:</p><figure><img loading="lazy" src="./assets/a7c89d84a16dcc2a00.png" alt="Example or diagram from the original study notes"></figure><p>Use messaging.</p><figure><img loading="lazy" src="./assets/f2fb5511fb76b52164.png" alt="Example or diagram from the original study notes"></figure><p>Advantages</p><p>Decoupling</p><p>Retry</p><p>Scalability</p><p>Reliability</p><p>Popular brokers</p><p>RabbitMQ</p><p>Apache Kafka</p><p>Azure Service Bus</p><p>Example</p><p>Customer places order.</p><p>Instead of</p><figure><img loading="lazy" src="./assets/245aaa7448ea6ec9be.png" alt="Example or diagram from the original study notes"></figure><p>Publish</p><figure><img loading="lazy" src="./assets/fc74a557ecb5624653.png" alt="Example or diagram from the original study notes"></figure><p>Everyone subscribes.</p><figure><img loading="lazy" src="./assets/68faa9699989220baf.png" alt="Example or diagram from the original study notes"></figure>','Instead of synchronous calls:
Use messaging.
Advantages
Decoupling
Retry
Scalability
Reliability
Popular brokers
RabbitMQ
Apache Kafka
Azure Service Bus
Example
Customer places order.
Instead of
Publish
Everyone subscribes.',5);
INSERT INTO lessons VALUES ('m6-l8','m6',6,'Caching','<p>Without cache</p><figure><img loading="lazy" src="./assets/ebe7c9e97348a2002e.png" alt="Example or diagram from the original study notes"></figure><p>Millions of requests overload SQL.</p><p>With cache</p><figure><img loading="lazy" src="./assets/b6018be1b7ac720fb7.png" alt="Example or diagram from the original study notes"></figure><p>Frequently cached</p><p>User profile</p><p>Product catalog</p><p>Exchange rates</p><p>Credit score</p><p>Don&#x27;t cache</p><p>Payments</p><p>Current balance</p><p>Security-sensitive data</p><p>Popular cache</p><p>Redis</p>','Without cache
Millions of requests overload SQL.
With cache
Frequently cached
User profile
Product catalog
Exchange rates
Credit score
Don''t cache
Payments
Current balance
Security-sensitive data
Popular cache
Redis',2);
INSERT INTO lessons VALUES ('m6-l9','m6',7,'Retry Pattern','<p>Sometimes failures are temporary.</p><figure><img loading="lazy" src="./assets/967d0a31cd80b2190b.png" alt="Example or diagram from the original study notes"></figure><p>Typical retries</p><figure><img loading="lazy" src="./assets/bf730900c1cf00f4d9.png" alt="Example or diagram from the original study notes"></figure><p>Usually use:</p><p>Exponential Backoff</p><figure><img loading="lazy" src="./assets/3df52148aaecae2755.png" alt="Example or diagram from the original study notes"></figure><p>Never retry forever.</p>','Sometimes failures are temporary.
Typical retries
Usually use:
Exponential Backoff
Never retry forever.',3);
INSERT INTO lessons VALUES ('m6-l10','m6',8,'Circuit Breaker','<p>Without it</p><figure><img loading="lazy" src="./assets/2131348483483ebc94.png" alt="Example or diagram from the original study notes"></figure><p>Circuit Breaker</p><figure><img loading="lazy" src="./assets/edd0cb08db880c0496.png" alt="Example or diagram from the original study notes"></figure><p>States</p><p>Closed</p><p>↓</p><p>Open</p><p>↓</p><p>Half Open</p><p>↓</p><p>Closed</p><p>Common implementation in .NET:</p><p>Polly</p>','Without it
Circuit Breaker
States
Closed
↓
Open
↓
Half Open
↓
Closed
Common implementation in .NET:
Polly',2);
INSERT INTO lessons VALUES ('m6-l11','m6',9,'Distributed Transactions','<p>One database</p><figure><img loading="lazy" src="./assets/bb51956719228f001c.png" alt="Example or diagram from the original study notes"></figure><p>Easy.</p><p>Multiple databases</p><figure><img loading="lazy" src="./assets/27cef95bf266364000.png" alt="Example or diagram from the original study notes"></figure><p>Now it&#x27;s hard.</p><p>Avoid</p><figure><img loading="lazy" src="./assets/1a9c890aaf77c5cf48.png" alt="Example or diagram from the original study notes"></figure><p>Instead</p><p>Use</p><p>Saga Pattern</p>','One database
Easy.
Multiple databases
Now it''s hard.
Avoid
Instead
Use
Saga Pattern',3);
INSERT INTO lessons VALUES ('m6-l12','m6',10,'Saga Example','<p>Customer orders laptop.</p><figure><img loading="lazy" src="./assets/6d34f61db63774016d.png" alt="Example or diagram from the original study notes"></figure><p>If Shipping fails</p><p>Compensating Actions</p><figure><img loading="lazy" src="./assets/f7bac4d6e3fa43a61f.png" alt="Example or diagram from the original study notes"></figure><p>This avoids two-phase commit (2PC), which is complex and doesn&#x27;t scale well in microservices.</p>','Customer orders laptop.
If Shipping fails
Compensating Actions
This avoids two-phase commit (2PC), which is complex and doesn''t scale well in microservices.',2);
INSERT INTO lessons VALUES ('m6-l13','m6',11,'Event-Driven Architecture','<p>Instead of direct calls</p><figure><img loading="lazy" src="./assets/810b29647a477fab93.png" alt="Example or diagram from the original study notes"></figure><p>Publish events.</p><figure><img loading="lazy" src="./assets/ee228382610cc56368.png" alt="Example or diagram from the original study notes"></figure><p>Consumers</p><figure><img loading="lazy" src="./assets/0b2cc3d7a59c7a5c5a.png" alt="Example or diagram from the original study notes"></figure><p>Producer doesn&#x27;t know consumers.</p><p>Advantages</p><p>Loose coupling</p><p>Scalability</p><p>Easier integrations</p><p>Example Event</p><figure><img loading="lazy" src="./assets/dab8a266ceff9129b0.png" alt="Example or diagram from the original study notes"></figure>','Instead of direct calls
Publish events.
Consumers
Producer doesn''t know consumers.
Advantages
Loose coupling
Scalability
Easier integrations
Example Event',4);
INSERT INTO lessons VALUES ('m6-l14','m6',12,'Eventual Consistency','<p>Interview favorite.</p><p>Traditional</p><figure><img loading="lazy" src="./assets/4fa0b2eefb7aec3c90.png" alt="Example or diagram from the original study notes"></figure><p>Microservices</p><figure><img loading="lazy" src="./assets/e487b26ea49f7fb5de.png" alt="Example or diagram from the original study notes"></figure><p>For a few seconds</p><p>Different services may have different data.</p><p>Eventually</p><p>Everything becomes consistent.</p><p>Explain</p><p>Eventual consistency trades immediate consistency for better scalability and resilience. Systems converge to a consistent state as asynchronous events are processed.</p>','Interview favorite.
Traditional
Microservices
For a few seconds
Different services may have different data.
Eventually
Everything becomes consistent.
Explain
Eventual consistency trades immediate consistency for better scalability and resilience. Systems converge to a consistent state as asynchronous events are processed.',2);
INSERT INTO lessons VALUES ('m6-l15','m6',13,'Example – Credit Report Platform (Very Relevant for TransUnion)','<p>Possible services:</p><figure><img loading="lazy" src="./assets/d769b7d5089bd91578.png" alt="Example or diagram from the original study notes"></figure><p>Flow</p><figure><img loading="lazy" src="./assets/fdc886efbf2c562292.png" alt="Example or diagram from the original study notes"></figure><p>Important design considerations:</p><p>Sensitive data encryption (in transit and at rest)</p><p>Audit trail for every access</p><p>Fine-grained authorization</p><p>Idempotent report requests where appropriate</p><p>Caching only for non-sensitive or carefully controlled data</p><p>Asynchronous generation for large reports</p>','Possible services:
Flow
Important design considerations:
Sensitive data encryption (in transit and at rest)
Audit trail for every access
Fine-grained authorization
Idempotent report requests where appropriate
Caching only for non-sensitive or carefully controlled data
Asynchronous generation for large reports',2);
INSERT INTO lessons VALUES ('m6-l16','m6',14,'Example – Fraud Detection Service','<figure><img loading="lazy" src="./assets/8e1b2009253703b641.png" alt="Example or diagram from the original study notes"></figure><p>If the fraud engine is temporarily unavailable:</p><p>Apply retries with exponential backoff for transient failures.</p><p>Use a circuit breaker to avoid overwhelming the failing service.</p><p>Queue transactions for asynchronous review if the business permits.</p><p>Monitor failures and alert operations teams.</p>','If the fraud engine is temporarily unavailable:
Apply retries with exponential backoff for transient failures.
Use a circuit breaker to avoid overwhelming the failing service.
Queue transactions for asynchronous review if the business permits.
Monitor failures and alert operations teams.',2);
INSERT INTO lessons VALUES ('m6-l17','m6',15,'Example – Notification System','<figure><img loading="lazy" src="./assets/59003978c2d2b8fe55.png" alt="Example or diagram from the original study notes"></figure><p>Benefits:</p><p>Channels can scale independently.</p><p>Failed deliveries can be retried without blocking the original request.</p><p>New channels (WhatsApp, Teams, etc.) can subscribe without changing producers.</p>','Benefits:
Channels can scale independently.
Failed deliveries can be retried without blocking the original request.
New channels (WhatsApp, Teams, etc.) can subscribe without changing producers.',2);
INSERT INTO lessons VALUES ('m6-l18','m6',16,'Example – Order Processing','<figure><img loading="lazy" src="./assets/ca79db366c6b3ce3b9.png" alt="Example or diagram from the original study notes"></figure><p>A typical Saga flow:</p><p>Create the order.</p><p>Reserve inventory.</p><p>Process payment.</p><p>Arrange shipping.</p><p>Send confirmation.</p><p>If payment fails, publish a compensating event to release the reserved inventory.</p>','A typical Saga flow:
Create the order.
Reserve inventory.
Process payment.
Arrange shipping.
Send confirmation.
If payment fails, publish a compensating event to release the reserved inventory.',2);
INSERT INTO lessons VALUES ('m6-l19','m6',17,'Example – Document Management','<figure><img loading="lazy" src="./assets/4a9842dc2eb06ba5d8.png" alt="Example or diagram from the original study notes"></figure><p>Typical flow:</p><p>Upload document.</p><p>Store the file in object storage.</p><p>Save metadata.</p><p>Publish a DocumentUploaded event.</p><p>Virus scanner validates the file.</p><p>OCR extracts searchable text.</p><p>Search index is updated asynchronously.</p>','Typical flow:
Upload document.
Store the file in object storage.
Save metadata.
Publish a DocumentUploaded event.
Virus scanner validates the file.
OCR extracts searchable text.
Search index is updated asynchronously.',2);
INSERT INTO lessons VALUES ('m6-l20','m6',18,'Common Interview Questions','<p>Here are questions that frequently come up for Lead-level candidates:</p><div class="tablewrap"><table><tr><td>Question</td><td>What the interviewer wants</td></tr><tr><td>Why choose microservices over a monolith?</td><td>Understand architectural trade-offs.</td></tr><tr><td>How do you scale to millions of requests?</td><td>Load balancing, horizontal scaling, caching, messaging.</td></tr><tr><td>What happens if a service is down?</td><td>Retries, circuit breakers, graceful degradation, monitoring.</td></tr><tr><td>How do you prevent duplicate requests?</td><td>Idempotency keys, unique constraints, deduplication.</td></tr><tr><td>How do you ensure reliable event delivery?</td><td>Outbox pattern, durable message brokers, retries, dead-letter queues.</td></tr><tr><td>How do services communicate?</td><td>REST/gRPC for synchronous calls; messaging for asynchronous workflows.</td></tr><tr><td>How do you monitor production?</td><td>Centralized logging, metrics, distributed tracing, health checks, alerts.</td></tr><tr><td>How do you secure APIs?</td><td>Authentication, authorization, TLS, rate limiting, input validation, secrets management.</td></tr></table></div><p>Lead-Level Design Principles</p><p>A strong Lead Developer answer consistently demonstrates these ideas:</p><p>Favor independent, loosely coupled services with clear ownership.</p><p>Use asynchronous messaging for long-running or cross-service workflows.</p><p>Design for failure using retries, circuit breakers, timeouts, and dead-letter queues.</p><p>Prefer eventual consistency with Saga patterns over distributed database transactions.</p><p>Scale horizontally with stateless services, caching, and load balancers.</p><p>Build in observability through structured logging, metrics, distributed tracing, and health checks from the start.</p><p>Make APIs secure, versioned, and idempotent where appropriate.</p><p>Explain trade-offs rather than presenting a single &quot;correct&quot; architecture. Interviewers are usually more interested in your reasoning than in a perfect diagram.</p><p>If you can clearly explain these concepts and sketch architectures like the examples above, you&#x27;ll be well prepared for the system design portion of a Senior or Lead .NET interview.</p>','Here are questions that frequently come up for Lead-level candidates:
Question | What the interviewer wants
Why choose microservices over a monolith? | Understand architectural trade-offs.
How do you scale to millions of requests? | Load balancing, horizontal scaling, caching, messaging.
What happens if a service is down? | Retries, circuit breakers, graceful degradation, monitoring.
How do you prevent duplicate requests? | Idempotency keys, unique constraints, deduplication.
How do you ensure reliable event delivery? | Outbox pattern, durable message brokers, retries, dead-letter queues.
How do services communicate? | REST/gRPC for synchronous calls; messaging for asynchronous workflows.
How do you monitor production? | Centralized logging, metrics, distributed tracing, health checks, alerts.
How do you secure APIs? | Authentication, authorization, TLS, rate limiting, input validation, secrets management.
Lead-Level Design Principles
A strong Lead Developer answer consistently demonstrates these ideas:
Favor independent, loosely coupled services with clear ownership.
Use asynchronous messaging for long-running or cross-service workflows.
Design for failure using retries, circuit breakers, timeouts, and dead-letter queues.
Prefer eventual consistency with Saga patterns over distributed database transactions.
Scale horizontally with stateless services, caching, and load balancers.
Build in observability through structured logging, metrics, distributed tracing, and health checks from the start.
Make APIs secure, versioned, and idempotent where appropriate.
Explain trade-offs rather than presenting a single "correct" architecture. Interviewers are usually more interested in your reasoning than in a perfect diagram.
If you can clearly explain these concepts and sketch architectures like the examples above, you''ll be well prepared for the system design portion of a Senior or Lead .NET interview.',2);
INSERT INTO modules VALUES ('m7',6,'Azure Cloud','Cloud services, deployment and observability','cloud','7-Azure(1).docx');
INSERT INTO lessons VALUES ('m7-l2','m7',0,'Azure','<p>These are some of the most common Azure topics for a Senior/Lead .NET Developer interview. The interviewer is usually trying to determine not only whether you know what each service does, but also when to use it instead of another Azure service.</p>','These are some of the most common Azure topics for a Senior/Lead .NET Developer interview. The interviewer is usually trying to determine not only whether you know what each service does, but also when to use it instead of another Azure service.',2);
INSERT INTO lessons VALUES ('m7-l3','m7',1,'Azure App Service','<p>One of the most common interview topics.</p><p>Azure App Service is a Platform as a Service (PaaS) used to host:</p><p>ASP.NET Core Web APIs</p><p>MVC applications</p><p>Web applications</p><p>Background jobs</p><p>REST APIs</p><p>Instead of managing a VM, Azure manages:</p><p>Windows/Linux OS</p><p>IIS</p><p>Scaling</p><p>Security</p><p>Load balancing</p><p>Patching</p><p>Example:</p><figure><img loading="lazy" src="./assets/769c4ed40f19e39d40.png" alt="Example or diagram from the original study notes"></figure><p>Features</p><p>Auto Scaling</p><p>Deployment Slots</p><p>HTTPS</p><p>Custom Domains</p><p>Managed Identity</p><p>CI/CD</p><p>Deployment Slots</p><p>One of the favorite interview questions.</p><p>Instead of deploying directly to production:</p><figure><img loading="lazy" src="./assets/66c18b250d52eb8fd9.png" alt="Example or diagram from the original study notes"></figure><p>Deploy to Staging</p><p>↓</p><p>Test</p><p>↓</p><p>Swap with Production</p><p>Result:</p><p>Zero downtime deployment.</p><p>Scaling</p><p>Vertical Scaling</p><figure><img loading="lazy" src="./assets/d6cf0cd0d802a98d79.png" alt="Example or diagram from the original study notes"></figure><p>Horizontal Scaling</p><figure><img loading="lazy" src="./assets/5b0a62da314f49e3b4.png" alt="Example or diagram from the original study notes"></figure><p>Horizontal scaling is preferred.</p><p>Interview Question</p><p>Why App Service instead of Virtual Machines?</p><p>Answer:</p><p>Less maintenance</p><p>Auto patching</p><p>Auto scaling</p><p>Built-in monitoring</p><p>Easier deployments</p>','One of the most common interview topics.
Azure App Service is a Platform as a Service (PaaS) used to host:
ASP.NET Core Web APIs
MVC applications
Web applications
Background jobs
REST APIs
Instead of managing a VM, Azure manages:
Windows/Linux OS
IIS
Scaling
Security
Load balancing
Patching
Example:
Features
Auto Scaling
Deployment Slots
HTTPS
Custom Domains
Managed Identity
CI/CD
Deployment Slots
One of the favorite interview questions.
Instead of deploying directly to production:
Deploy to Staging
↓
Test
↓
Swap with Production
Result:
Zero downtime deployment.
Scaling
Vertical Scaling
Horizontal Scaling
Horizontal scaling is preferred.
Interview Question
Why App Service instead of Virtual Machines?
Answer:
Less maintenance
Auto patching
Auto scaling
Built-in monitoring
Easier deployments',5);
INSERT INTO lessons VALUES ('m7-l4','m7',2,'Azure Functions','<p>Serverless computing.</p><p>You only execute code when needed.</p><p>Example:</p><figure><img loading="lazy" src="./assets/f44a7fa471e826b36e.png" alt="Example or diagram from the original study notes"></figure><p>No server management.</p><p>Triggers</p><p>HTTP Trigger</p><figure><img loading="lazy" src="./assets/b6f0e4e04b179c5222.png" alt="Example or diagram from the original study notes"></figure><p>Timer Trigger</p><figure><img loading="lazy" src="./assets/61c2ab00317848f4f8.png" alt="Example or diagram from the original study notes"></figure><p>Queue Trigger</p><figure><img loading="lazy" src="./assets/3743106f6782eb2ea1.png" alt="Example or diagram from the original study notes"></figure><p>Blob Trigger</p><figure><img loading="lazy" src="./assets/5650ed17740dab331f.png" alt="Example or diagram from the original study notes"></figure><p>Event Grid Trigger</p><figure><img loading="lazy" src="./assets/b6b70a126923b7f387.png" alt="Example or diagram from the original study notes"></figure><p>Execution Model</p><figure><img loading="lazy" src="./assets/ff9a5696dfd80b75b5.png" alt="Example or diagram from the original study notes"></figure><p>Consumption Plan</p><p>Pay only when executing.</p><p>Premium Plan</p><p>Always warm</p><p>No cold start</p><p>More memory</p><p>Common Use Cases</p><p>Image processing</p><p>Notifications</p><p>Scheduled jobs</p><p>ETL</p><p>Webhooks</p><p>Interview Question</p><p>When should you NOT use Azure Functions?</p><p>Answer:</p><p>Long-running workflows</p><p>High-memory applications</p><p>Stateful applications</p>','Serverless computing.
You only execute code when needed.
Example:
No server management.
Triggers
HTTP Trigger
Timer Trigger
Queue Trigger
Blob Trigger
Event Grid Trigger
Execution Model
Consumption Plan
Pay only when executing.
Premium Plan
Always warm
No cold start
More memory
Common Use Cases
Image processing
Notifications
Scheduled jobs
ETL
Webhooks
Interview Question
When should you NOT use Azure Functions?
Answer:
Long-running workflows
High-memory applications
Stateful applications',7);
INSERT INTO lessons VALUES ('m7-l5','m7',3,'Azure Service Bus','<p>Enterprise message broker.</p><p>It allows systems to communicate asynchronously.</p><figure><img loading="lazy" src="./assets/aaff6742e6c16aeb37.png" alt="Example or diagram from the original study notes"></figure><p>The API returns immediately.</p><p>Worker processes later.</p><p>Queue</p><p>One consumer.</p><figure><img loading="lazy" src="./assets/a1741f784fb78a0da6.png" alt="Example or diagram from the original study notes"></figure><p>Topic</p><p>Multiple consumers.</p><figure><img loading="lazy" src="./assets/963b6bc925e296fc3a.png" alt="Example or diagram from the original study notes"></figure><p>Features</p><p>Dead Letter Queue</p><p>Retry</p><p>Duplicate Detection</p><p>FIFO (Sessions)</p><p>Scheduled Messages</p><p>When to use</p><p>Reliable messaging.</p><p>Example:</p><figure><img loading="lazy" src="./assets/6350b20fab49f6747b.png" alt="Example or diagram from the original study notes"></figure><p>Interview Question</p><p>Service Bus vs Event Grid?</p><p>Service Bus:</p><p>Reliable commands.</p><p>Event Grid:</p><p>Notifications.</p>','Enterprise message broker.
It allows systems to communicate asynchronously.
The API returns immediately.
Worker processes later.
Queue
One consumer.
Topic
Multiple consumers.
Features
Dead Letter Queue
Retry
Duplicate Detection
FIFO (Sessions)
Scheduled Messages
When to use
Reliable messaging.
Example:
Interview Question
Service Bus vs Event Grid?
Service Bus:
Reliable commands.
Event Grid:
Notifications.',4);
INSERT INTO lessons VALUES ('m7-l6','m7',4,'Event Grid','<p>Event-driven service.</p><p>It delivers notifications.</p><p>Example</p><figure><img loading="lazy" src="./assets/5b7079ff0bb811437d.png" alt="Example or diagram from the original study notes"></figure><p>Characteristics</p><p>Very fast</p><p>Push model</p><p>Many subscribers</p><p>Serverless</p><p>Example</p><figure><img loading="lazy" src="./assets/b64cb2b2c2812b9962.png" alt="Example or diagram from the original study notes"></figure><p>Interview Question</p><p>Event Grid vs Service Bus</p><p>Service Bus</p><p>Reliable command processing</p><p>Event Grid</p><p>Broadcast events</p>','Event-driven service.
It delivers notifications.
Example
Characteristics
Very fast
Push model
Many subscribers
Serverless
Example
Interview Question
Event Grid vs Service Bus
Service Bus
Reliable command processing
Event Grid
Broadcast events',2);
INSERT INTO lessons VALUES ('m7-l7','m7',5,'Key Vault','<p>Stores secrets securely.</p><figure><img loading="lazy" src="./assets/292e34cbea29396f4e.png" alt="Example or diagram from the original study notes"></figure><p>Use</p><figure><img loading="lazy" src="./assets/044519f9297ddf5da1.png" alt="Example or diagram from the original study notes"></figure><p>Stores</p><p>Secrets</p><p>Certificates</p><p>Encryption Keys</p><p>Managed Identity</p><p>Instead of:</p><figure><img loading="lazy" src="./assets/3c48ce112b1d8491a3.png" alt="Example or diagram from the original study notes"></figure><p>Azure authenticates automatically.</p><p>Very common interview topic.</p><p>Benefits</p><p>No secrets in code.</p><p>No secrets in Git.</p><p>Automatic rotation.</p><p>Example</p><figure><img loading="lazy" src="./assets/fa432ca14f95f2c79c.png" alt="Example or diagram from the original study notes"></figure><p>Interview Question</p><p>Why use Key Vault?</p><p>Security.</p><p>Secrets never appear in source code.</p>','Stores secrets securely.
Use
Stores
Secrets
Certificates
Encryption Keys
Managed Identity
Instead of:
Azure authenticates automatically.
Very common interview topic.
Benefits
No secrets in code.
No secrets in Git.
Automatic rotation.
Example
Interview Question
Why use Key Vault?
Security.
Secrets never appear in source code.',4);
INSERT INTO lessons VALUES ('m7-l8','m7',6,'Azure Storage','<p>Very inexpensive storage.</p><p>Four main services.</p><p>Blob Storage</p><p>Stores files.</p><p>Examples</p><p>Images</p><p>Videos</p><p>PDFs</p><p>Backups</p><p>Queue Storage</p><p>Simple messaging.</p><p>Less advanced than Service Bus.</p><p>Table Storage</p><p>NoSQL key-value storage.</p><p>File Storage</p><p>SMB shared folders.</p><p>Blob Tiers</p><p>Hot</p><p>Frequently accessed</p><p>Cool</p><p>Sometimes accessed</p><p>Archive</p><p>Rarely accessed</p><p>Example</p><figure><img loading="lazy" src="./assets/c64f788c97ec905b83.png" alt="Example or diagram from the original study notes"></figure>','Very inexpensive storage.
Four main services.
Blob Storage
Stores files.
Examples
Images
Videos
PDFs
Backups
Queue Storage
Simple messaging.
Less advanced than Service Bus.
Table Storage
NoSQL key-value storage.
File Storage
SMB shared folders.
Blob Tiers
Hot
Frequently accessed
Cool
Sometimes accessed
Archive
Rarely accessed
Example',2);
INSERT INTO lessons VALUES ('m7-l9','m7',7,'Azure SQL','<p>Managed SQL Server.</p><p>Microsoft manages</p><p>Backup</p><p>HA</p><p>Updates</p><p>Monitoring</p><p>Supports</p><p>T-SQL</p><p>Stored Procedures</p><p>Indexes</p><p>Transactions</p><p>Features</p><p>Geo-replication</p><p>Automatic Backup</p><p>Point-in-time Restore</p><p>Elastic Pools</p><p>When to use</p><p>Relational data.</p><figure><img loading="lazy" src="./assets/2a2869f57b61caa906.png" alt="Example or diagram from the original study notes"></figure><p>Interview Question</p><p>Azure SQL vs SQL Server VM</p><p>Azure SQL</p><p>Managed</p><p>SQL VM</p><p>You manage everything.</p>','Managed SQL Server.
Microsoft manages
Backup
HA
Updates
Monitoring
Supports
T-SQL
Stored Procedures
Indexes
Transactions
Features
Geo-replication
Automatic Backup
Point-in-time Restore
Elastic Pools
When to use
Relational data.
Interview Question
Azure SQL vs SQL Server VM
Azure SQL
Managed
SQL VM
You manage everything.',2);
INSERT INTO lessons VALUES ('m7-l10','m7',8,'Cosmos DB','<p>Microsoft&#x27;s globally distributed NoSQL database.</p><p>Stores JSON documents.</p><p>Example</p><figure><img loading="lazy" src="./assets/e7930baad6bb219786.png" alt="Example or diagram from the original study notes"></figure><p>Features</p><p>Global replication</p><p>Very low latency</p><p>Automatic scaling</p><p>Multi-region writes</p><p>Multiple APIs</p><p>SQL API</p><p>MongoDB</p><p>Cassandra</p><p>Gremlin</p><p>Table</p><p>Partition Key</p><p>Very common interview question.</p><p>Bad</p><figure><img loading="lazy" src="./assets/bcd5d31e2c991f7153.png" alt="Example or diagram from the original study notes"></figure><p>Good</p><figure><img loading="lazy" src="./assets/b83050b1057e8ba650.png" alt="Example or diagram from the original study notes"></figure><p>Choose a key with high cardinality to distribute data evenly and avoid hot partitions.</p><p>Consistency Levels</p><p>Five levels</p><p>Strong</p><p>Bounded Staleness</p><p>Session</p><p>Consistent Prefix</p><p>Eventual</p><p>When to use Cosmos DB</p><p>Massive scale</p><p>Global applications</p><p>Flexible JSON documents</p><p>Low latency</p><p>Cosmos DB vs Azure SQL</p><div class="tablewrap"><table><tr><td>Azure SQL</td><td>Cosmos DB</td></tr><tr><td>Relational</td><td>NoSQL</td></tr><tr><td>ACID</td><td>Flexible consistency</td></tr><tr><td>JOINs</td><td>Limited JOIN support</td></tr><tr><td>Fixed schema</td><td>Schema-less</td></tr><tr><td>T-SQL</td><td>JSON documents</td></tr></table></div>','Microsoft''s globally distributed NoSQL database.
Stores JSON documents.
Example
Features
Global replication
Very low latency
Automatic scaling
Multi-region writes
Multiple APIs
SQL API
MongoDB
Cassandra
Gremlin
Table
Partition Key
Very common interview question.
Bad
Good
Choose a key with high cardinality to distribute data evenly and avoid hot partitions.
Consistency Levels
Five levels
Strong
Bounded Staleness
Session
Consistent Prefix
Eventual
When to use Cosmos DB
Massive scale
Global applications
Flexible JSON documents
Low latency
Cosmos DB vs Azure SQL
Azure SQL | Cosmos DB
Relational | NoSQL
ACID | Flexible consistency
JOINs | Limited JOIN support
Fixed schema | Schema-less
T-SQL | JSON documents',4);
INSERT INTO lessons VALUES ('m7-l11','m7',9,'Azure Kubernetes Service (AKS)','<p>Managed Kubernetes.</p><p>Used for containerized applications.</p><p>Architecture</p><figure><img loading="lazy" src="./assets/3890d97a1f5b404c85.png" alt="Example or diagram from the original study notes"></figure><p>Why AKS?</p><p>Microservices</p><p>Auto scaling</p><p>Rolling deployments</p><p>Self-healing</p><p>High availability</p><p>Example</p><figure><img loading="lazy" src="./assets/78cfef319394552393.png" alt="Example or diagram from the original study notes"></figure><p>Each runs in its own container.</p><p>Kubernetes Concepts</p><p>Pod</p><p>Smallest deployable unit.</p><p>Deployment</p><p>Defines the desired number of Pods.</p><p>Service</p><p>Exposes Pods internally or externally.</p><p>Ingress</p><p>HTTP routing to services.</p><p>ConfigMap</p><p>Configuration.</p><p>Secret</p><p>Sensitive configuration.</p><p>Interview Question</p><p>AKS vs App Service</p><p>App Service</p><p>Simple web apps</p><p>APIs</p><p>Easier management</p><p>AKS</p><p>Microservices</p><p>Containers</p><p>Complex distributed systems</p><p>Maximum flexibility</p>','Managed Kubernetes.
Used for containerized applications.
Architecture
Why AKS?
Microservices
Auto scaling
Rolling deployments
Self-healing
High availability
Example
Each runs in its own container.
Kubernetes Concepts
Pod
Smallest deployable unit.
Deployment
Defines the desired number of Pods.
Service
Exposes Pods internally or externally.
Ingress
HTTP routing to services.
ConfigMap
Configuration.
Secret
Sensitive configuration.
Interview Question
AKS vs App Service
App Service
Simple web apps
APIs
Easier management
AKS
Microservices
Containers
Complex distributed systems
Maximum flexibility',2);
INSERT INTO lessons VALUES ('m7-l12','m7',10,'Application Insights','<p>Azure&#x27;s monitoring and observability service.</p><p>Tracks:</p><p>Requests</p><p>Exceptions</p><p>Performance</p><p>Dependencies</p><p>Availability</p><p>Custom Events</p><p>Traces</p><p>Example</p><figure><img loading="lazy" src="./assets/296965e4c81f4ecbb1.png" alt="Example or diagram from the original study notes"></figure><p>Every dependency call is tracked.</p><p>Useful Metrics</p><p>Response time</p><p>Failure rate</p><p>Request count</p><p>Dependency duration</p><p>Availability</p><p>Distributed Tracing</p><p>Application Insights can correlate a single request across multiple services:</p><figure><img loading="lazy" src="./assets/371a6fff6b6bc3a6b1.png" alt="Example or diagram from the original study notes"></figure><p>You can see the entire request flow, making it much easier to identify where latency or failures occur.</p>','Azure''s monitoring and observability service.
Tracks:
Requests
Exceptions
Performance
Dependencies
Availability
Custom Events
Traces
Example
Every dependency call is tracked.
Useful Metrics
Response time
Failure rate
Request count
Dependency duration
Availability
Distributed Tracing
Application Insights can correlate a single request across multiple services:
You can see the entire request flow, making it much easier to identify where latency or failures occur.',2);
INSERT INTO lessons VALUES ('m7-l13','m7',11,'Logging','<p>With ASP.NET Core:</p><figure><img loading="lazy" src="./assets/efe4380e6c44eafa90.png" alt="Example or diagram from the original study notes"></figure><p>Application Insights collects and indexes these logs for querying and alerting.</p>','With ASP.NET Core:
Application Insights collects and indexes these logs for querying and alerting.',2);
INSERT INTO lessons VALUES ('m7-l14','m7',12,'Common Azure Architecture Interview Scenario','<p>A common Lead-level system design question is:</p><p>Design an e-commerce platform on Azure.</p><p>A strong high-level architecture could look like this:</p><figure><img loading="lazy" src="./assets/163fc341f5969a4f49.png" alt="Example or diagram from the original study notes"></figure><p>In this design:</p><p>Azure App Service hosts the public API.</p><p>Azure SQL stores transactional data.</p><p>Azure Service Bus decouples order processing from background tasks.</p><p>Azure Functions process asynchronous work such as sending emails, generating invoices, or resizing uploaded images.</p><p>Blob Storage stores documents and images.</p><p>Key Vault secures connection strings, API keys, and certificates.</p><p>Application Insights provides monitoring, logging, distributed tracing, and alerts.</p><p>Interview Tips</p><p>For Lead Developer interviews, expect scenario-based questions rather than simple definitions, such as:</p><p>&quot;Why would you choose Azure Functions over an App Service?&quot;</p><p>&quot;When would Service Bus be a better choice than Event Grid?&quot;</p><p>&quot;Why store secrets in Key Vault instead of configuration files?&quot;</p><p>&quot;Would you choose Azure SQL or Cosmos DB for this application, and why?&quot;</p><p>&quot;When is AKS justified instead of deploying to App Service?&quot;</p><p>&quot;How would you monitor a production system using Application Insights?&quot;</p><p>Being able to justify these architectural decisions—and discuss trade-offs—is often more important than knowing the services&#x27; features by memory.</p>','A common Lead-level system design question is:
Design an e-commerce platform on Azure.
A strong high-level architecture could look like this:
In this design:
Azure App Service hosts the public API.
Azure SQL stores transactional data.
Azure Service Bus decouples order processing from background tasks.
Azure Functions process asynchronous work such as sending emails, generating invoices, or resizing uploaded images.
Blob Storage stores documents and images.
Key Vault secures connection strings, API keys, and certificates.
Application Insights provides monitoring, logging, distributed tracing, and alerts.
Interview Tips
For Lead Developer interviews, expect scenario-based questions rather than simple definitions, such as:
"Why would you choose Azure Functions over an App Service?"
"When would Service Bus be a better choice than Event Grid?"
"Why store secrets in Key Vault instead of configuration files?"
"Would you choose Azure SQL or Cosmos DB for this application, and why?"
"When is AKS justified instead of deploying to App Service?"
"How would you monitor a production system using Application Insights?"
Being able to justify these architectural decisions—and discuss trade-offs—is often more important than knowing the services'' features by memory.',2);
INSERT INTO modules VALUES ('m8',7,'Distributed Systems','Reliable messaging, consistency and resilience','network','8-Distributed Systems(1).docx');
INSERT INTO lessons VALUES ('m8-l2','m8',0,'Distributed Systems','<p>These are among the most common topics for Lead .NET Developer interviews because they test your understanding of building reliable, scalable microservices. I&#x27;ll explain each concept with definitions, practical examples, interview tips, and common follow-up questions.</p>','These are among the most common topics for Lead .NET Developer interviews because they test your understanding of building reliable, scalable microservices. I''ll explain each concept with definitions, practical examples, interview tips, and common follow-up questions.',2);
INSERT INTO lessons VALUES ('m8-l3','m8',1,'Idempotency','<p>Definition</p><p>An operation is idempotent if performing it multiple times produces the same result as performing it once.</p><p>This is critical in distributed systems because network failures often cause clients to retry requests.</p><p>Imagine a payment request:</p><figure><img loading="lazy" src="./assets/8e6dc43412dbab451c.png" alt="Example or diagram from the original study notes"></figure><p>The server processes the payment.</p><p>Before the client receives the response, the network disconnects.</p><p>The client retries.</p><p>Without idempotency:</p><figure><img loading="lazy" src="./assets/201b387b9e4a5f5cf0.png" alt="Example or diagram from the original study notes"></figure><p>With idempotency:</p><figure><img loading="lazy" src="./assets/c054f6d0a5e156ee64.png" alt="Example or diagram from the original study notes"></figure><p>Retry:</p><figure><img loading="lazy" src="./assets/d0725645813e3648ca.png" alt="Example or diagram from the original study notes"></figure><p>Common implementation</p><p>Store:</p><figure><img loading="lazy" src="./assets/f16cb6df8044acb832.png" alt="Example or diagram from the original study notes"></figure><p>Next request:</p><figure><img loading="lazy" src="./assets/04a3355f7a61ef70bf.png" alt="Example or diagram from the original study notes"></figure><p>.NET example</p><figure><img loading="lazy" src="./assets/2f8e4bdb9e240f2b93.png" alt="Example or diagram from the original study notes"></figure><p>Interview question</p><p>Q: Why isn&#x27;t GET the only idempotent HTTP verb?</p><p>Answer:</p><p>HTTP methods:</p><figure><img loading="lazy" src="./assets/2a8d81c3cca075e3a6.png" alt="Example or diagram from the original study notes"></figure><p>PUT replaces the same resource every time.</p><p>DELETE deleting twice still results in &quot;deleted.&quot;</p>','Definition
An operation is idempotent if performing it multiple times produces the same result as performing it once.
This is critical in distributed systems because network failures often cause clients to retry requests.
Imagine a payment request:
The server processes the payment.
Before the client receives the response, the network disconnects.
The client retries.
Without idempotency:
With idempotency:
Retry:
Common implementation
Store:
Next request:
.NET example
Interview question
Q: Why isn''t GET the only idempotent HTTP verb?
Answer:
HTTP methods:
PUT replaces the same resource every time.
DELETE deleting twice still results in "deleted."',9);
INSERT INTO lessons VALUES ('m8-l4','m8',2,'Retry','<p>Retries handle temporary failures.</p><p>Examples:</p><p>Network timeout</p><p>Temporary SQL outage</p><p>Azure Service Bus unavailable</p><p>External API returns 503</p><p>Instead of failing immediately:</p><figure><img loading="lazy" src="./assets/b31cb5d90ad1be66a9.png" alt="Example or diagram from the original study notes"></figure><p>Good retry candidates</p><p>✔ HTTP 503</p><p>✔ Timeout</p><p>✔ Lost connection</p><p>✔ Service unavailable</p><p>Bad retry candidates</p><p>❌ Validation errors</p><p>❌ Authentication failure</p><p>❌ Duplicate key</p><p>❌ Business rule violation</p><p>Polly example</p><figure><img loading="lazy" src="./assets/d15b081046ca8f5be6.png" alt="Example or diagram from the original study notes"></figure><p>Interview follow-up</p><p>Should we retry forever?</p><p>No.</p><p>Otherwise:</p><p>server overload</p><p>infinite loops</p><p>duplicate processing</p><p>Always combine retries with:</p><p>maximum attempts</p><p>exponential backoff</p><p>circuit breaker</p>','Retries handle temporary failures.
Examples:
Network timeout
Temporary SQL outage
Azure Service Bus unavailable
External API returns 503
Instead of failing immediately:
Good retry candidates
✔ HTTP 503
✔ Timeout
✔ Lost connection
✔ Service unavailable
Bad retry candidates
❌ Validation errors
❌ Authentication failure
❌ Duplicate key
❌ Business rule violation
Polly example
Interview follow-up
Should we retry forever?
No.
Otherwise:
server overload
infinite loops
duplicate processing
Always combine retries with:
maximum attempts
exponential backoff
circuit breaker',2);
INSERT INTO lessons VALUES ('m8-l5','m8',3,'Exponential Backoff','<p>Instead of retrying immediately:</p><figure><img loading="lazy" src="./assets/9f14ea040fc28a2d70.png" alt="Example or diagram from the original study notes"></figure><p>We wait longer each time.</p><p>Example:</p><figure><img loading="lazy" src="./assets/5a387b746d95e39736.png" alt="Example or diagram from the original study notes"></figure><p>Formula:</p><figure><img loading="lazy" src="./assets/c512f6f4144a9c0afd.png" alt="Example or diagram from the original study notes"></figure><p>Example:</p><figure><img loading="lazy" src="./assets/e6b6bcb95097e17f77.png" alt="Example or diagram from the original study notes"></figure><p>Often a small random jitter is added so many clients don&#x27;t all retry simultaneously.</p><p>Polly</p><figure><img loading="lazy" src="./assets/8945f0ee3fc03ec663.png" alt="Example or diagram from the original study notes"></figure><p>Interview question</p><p>Why exponential instead of constant?</p><p>Because immediate retries may worsen outages by overwhelming an already struggling service.</p>','Instead of retrying immediately:
We wait longer each time.
Example:
Formula:
Example:
Often a small random jitter is added so many clients don''t all retry simultaneously.
Polly
Interview question
Why exponential instead of constant?
Because immediate retries may worsen outages by overwhelming an already struggling service.',5);
INSERT INTO lessons VALUES ('m8-l6','m8',4,'Message Ordering','<p>Distributed systems often process messages asynchronously.</p><p>Example:</p><figure><img loading="lazy" src="./assets/bb40a37f466e7c7d75.png" alt="Example or diagram from the original study notes"></figure><p>Correct order:</p><figure><img loading="lazy" src="./assets/4da4654aac85d1bb6c.png" alt="Example or diagram from the original study notes"></figure><p>Wrong order:</p><figure><img loading="lazy" src="./assets/a1942a2f3f52ab35c8.png" alt="Example or diagram from the original study notes"></figure><p>This simple example ends correctly, but many business workflows don&#x27;t. For example:</p><figure><img loading="lazy" src="./assets/62bd749cf4235328f5.png" alt="Example or diagram from the original study notes"></figure><p>If OrderShipped arrives before OrderPaid, the workflow fails.</p><p>Solutions</p><p>Partition by key (all events for an order go to the same partition).</p><p>Use sequence numbers.</p><p>Include timestamps or version numbers.</p><p>Design consumers to tolerate some out-of-order events when possible.</p>','Distributed systems often process messages asynchronously.
Example:
Correct order:
Wrong order:
This simple example ends correctly, but many business workflows don''t. For example:
If OrderShipped arrives before OrderPaid, the workflow fails.
Solutions
Partition by key (all events for an order go to the same partition).
Use sequence numbers.
Include timestamps or version numbers.
Design consumers to tolerate some out-of-order events when possible.',4);
INSERT INTO lessons VALUES ('m8-l7','m8',5,'Dead Letter Queue (DLQ)','<p>A message may fail repeatedly.</p><p>Example:</p><figure><img loading="lazy" src="./assets/138380b074b70e543a.png" alt="Example or diagram from the original study notes"></figure><p>Without a DLQ:</p><figure><img loading="lazy" src="./assets/558db64e4681e1e769.png" alt="Example or diagram from the original study notes"></figure><p>With a DLQ:</p><figure><img loading="lazy" src="./assets/856545b5de0bc675b0.png" alt="Example or diagram from the original study notes"></figure><p>Operations can inspect and replay or fix the problematic message.</p><p>Reasons messages go to the DLQ</p><p>Invalid JSON</p><p>Missing fields</p><p>Poison messages</p><p>Too many retries</p><p>Expired messages</p><p>Azure Service Bus, RabbitMQ, and many other brokers support this pattern.</p>','A message may fail repeatedly.
Example:
Without a DLQ:
With a DLQ:
Operations can inspect and replay or fix the problematic message.
Reasons messages go to the DLQ
Invalid JSON
Missing fields
Poison messages
Too many retries
Expired messages
Azure Service Bus, RabbitMQ, and many other brokers support this pattern.',3);
INSERT INTO lessons VALUES ('m8-l8','m8',6,'Outbox Pattern','<p>Problem:</p><figure><img loading="lazy" src="./assets/3586d1d36cdfce87c9.png" alt="Example or diagram from the original study notes"></figure><p>Suppose:</p><figure><img loading="lazy" src="./assets/aabfe0ee36e3048df5.png" alt="Example or diagram from the original study notes"></figure><p>Other services never learn the order exists.</p><p>Solution</p><figure><img loading="lazy" src="./assets/54491de5ddd52cb982.png" alt="Example or diagram from the original study notes"></figure><p>Later:</p><figure><img loading="lazy" src="./assets/37dbcda4fb4aecdb9a.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/a81037e48c0b55e62f.png" alt="Example or diagram from the original study notes"></figure><p>Benefits:</p><p>Prevents lost events.</p><p>Avoids distributed transactions.</p><p>Guarantees eventual delivery.</p>','Problem:
Suppose:
Other services never learn the order exists.
Solution
Later:
Benefits:
Prevents lost events.
Avoids distributed transactions.
Guarantees eventual delivery.',5);
INSERT INTO lessons VALUES ('m8-l9','m8',7,'Saga Pattern','<p>A saga manages transactions across multiple services using local transactions plus compensating actions.</p><p>Example: travel booking</p><figure><img loading="lazy" src="./assets/091fc88456010786af.png" alt="Example or diagram from the original study notes"></figure><p>If booking the car fails:</p><figure><img loading="lazy" src="./assets/c354321aeb47888155.png" alt="Example or diagram from the original study notes"></figure><p>Instead of one giant distributed transaction, each service commits locally and can undo its work if needed.</p><p>Two common styles:</p><p>Choreography</p><p>Services react to events without a central coordinator.</p><figure><img loading="lazy" src="./assets/f64f4c422b80d982a5.png" alt="Example or diagram from the original study notes"></figure><p>Pros:</p><p>Loosely coupled</p><p>Cons:</p><p>Harder to trace</p><p>Complex flows</p><p>Orchestration</p><p>A central coordinator drives the process.</p><figure><img loading="lazy" src="./assets/367223b9b39bf104b5.png" alt="Example or diagram from the original study notes"></figure><p>Pros:</p><p>Easier monitoring</p><p>Simpler debugging</p><p>Cons:</p><p>Central component to maintain</p>','A saga manages transactions across multiple services using local transactions plus compensating actions.
Example: travel booking
If booking the car fails:
Instead of one giant distributed transaction, each service commits locally and can undo its work if needed.
Two common styles:
Choreography
Services react to events without a central coordinator.
Pros:
Loosely coupled
Cons:
Harder to trace
Complex flows
Orchestration
A central coordinator drives the process.
Pros:
Easier monitoring
Simpler debugging
Cons:
Central component to maintain',4);
INSERT INTO lessons VALUES ('m8-l10','m8',8,'CQRS (Command Query Responsibility Segregation)','<p>Separate operations that modify data from those that read data.</p><p>Instead of:</p><figure><img loading="lazy" src="./assets/ee9cfc7ed1cc93bba9.png" alt="Example or diagram from the original study notes"></figure><p>Split them into:</p><figure><img loading="lazy" src="./assets/daa233d935f40dc4a8.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/36e7f70bcb518c8ce9.png" alt="Example or diagram from the original study notes"></figure><p>Reports</p><p>Benefits:</p><p>Independent scaling.</p><p>Read models optimized for queries.</p><p>Different databases if needed.</p><p>Example:</p><figure><img loading="lazy" src="./assets/d49c638c0c1f237370.png" alt="Example or diagram from the original study notes"></figure><p>CQRS is especially useful in systems with complex reporting or high read traffic.</p>','Separate operations that modify data from those that read data.
Instead of:
Split them into:
Reports
Benefits:
Independent scaling.
Read models optimized for queries.
Different databases if needed.
Example:
CQRS is especially useful in systems with complex reporting or high read traffic.',4);
INSERT INTO lessons VALUES ('m8-l11','m8',9,'Event Sourcing','<p>Instead of storing only the latest state, store every state-changing event.</p><p>Traditional database:</p><figure><img loading="lazy" src="./assets/62ee25d11d7b882b9b.png" alt="Example or diagram from the original study notes"></figure><p>Event Sourcing:</p><figure><img loading="lazy" src="./assets/f53d094e020bf0df8b.png" alt="Example or diagram from the original study notes"></figure><p>Current balance is calculated by replaying the events:</p><figure><img loading="lazy" src="./assets/9e77342d60debb7de0.png" alt="Example or diagram from the original study notes"></figure><p>Benefits:</p><p>Complete audit history.</p><p>Easy debugging.</p><p>Ability to reconstruct past state.</p><p>Supports temporal analysis.</p><p>Challenges:</p><p>Rebuilding state can be slow, so systems often use snapshots (periodically saving the current state).</p><p>Increased implementation complexity.</p><p>Event versioning over time.</p>','Instead of storing only the latest state, store every state-changing event.
Traditional database:
Event Sourcing:
Current balance is calculated by replaying the events:
Benefits:
Complete audit history.
Easy debugging.
Ability to reconstruct past state.
Supports temporal analysis.
Challenges:
Rebuilding state can be slow, so systems often use snapshots (periodically saving the current state).
Increased implementation complexity.
Event versioning over time.',3);
INSERT INTO lessons VALUES ('m8-l12','m8',10,'How these patterns work together','<p>A typical microservice workflow combines several of these concepts:</p><figure><img loading="lazy" src="./assets/15c27fc42525d8ac3d.png" alt="Example or diagram from the original study notes"></figure>','A typical microservice workflow combines several of these concepts:',2);
INSERT INTO lessons VALUES ('m8-l13','m8',11,'Interview Tips','<p>For a Lead .NET Developer interview, you should be able to answer these confidently:</p><p>Idempotency: Prevent duplicate operations by using unique request identifiers.</p><p>Retry: Retry only transient failures and always limit attempts.</p><p>Exponential Backoff: Increase delay between retries and add jitter to reduce load spikes.</p><p>Message Ordering: Preserve order when business rules depend on event sequence.</p><p>Dead Letter Queue: Isolate poison messages after retry limits are exceeded.</p><p>Outbox Pattern: Save business data and pending events atomically, then publish asynchronously.</p><p>Saga Pattern: Coordinate distributed business transactions using compensating actions instead of distributed transactions.</p><p>CQRS: Separate write and read models to optimize scalability and maintainability.</p><p>Event Sourcing: Persist events as the source of truth and reconstruct state by replaying them.</p><p>These topics are very common in interviews at companies such as TransUnion, Microsoft, Amazon, and other organizations building cloud-native, event-driven systems, especially for senior and lead engineering roles.</p>','For a Lead .NET Developer interview, you should be able to answer these confidently:
Idempotency: Prevent duplicate operations by using unique request identifiers.
Retry: Retry only transient failures and always limit attempts.
Exponential Backoff: Increase delay between retries and add jitter to reduce load spikes.
Message Ordering: Preserve order when business rules depend on event sequence.
Dead Letter Queue: Isolate poison messages after retry limits are exceeded.
Outbox Pattern: Save business data and pending events atomically, then publish asynchronously.
Saga Pattern: Coordinate distributed business transactions using compensating actions instead of distributed transactions.
CQRS: Separate write and read models to optimize scalability and maintainability.
Event Sourcing: Persist events as the source of truth and reconstruct state by replaying them.
These topics are very common in interviews at companies such as TransUnion, Microsoft, Amazon, and other organizations building cloud-native, event-driven systems, especially for senior and lead engineering roles.',2);
INSERT INTO modules VALUES ('m9',8,'Design Patterns','Reusable solutions and architectural trade-offs','blocks','9-Design Patterns(1).docx');
INSERT INTO lessons VALUES ('m9-l2','m9',0,'Design Patterns','<p>These are among the most common design patterns asked in Senior and Lead .NET interviews. Interviewers usually don&#x27;t just ask for definitions—they want to know when to use them, their pros and cons, and how you&#x27;d implement them in C#.</p>','These are among the most common design patterns asked in Senior and Lead .NET interviews. Interviewers usually don''t just ask for definitions—they want to know when to use them, their pros and cons, and how you''d implement them in C#.',2);
INSERT INTO lessons VALUES ('m9-l3','m9',1,'Factory Pattern','<p>Purpose</p><p>The Factory Pattern creates objects without exposing the creation logic to the client.</p><p>Instead of:</p><figure><img loading="lazy" src="./assets/982c85b96c4b81a91c.png" alt="Example or diagram from the original study notes"></figure><p>you do:</p><figure><img loading="lazy" src="./assets/0d6725457187eef388.png" alt="Example or diagram from the original study notes"></figure><p>The client doesn&#x27;t know which class is instantiated.</p><p>Problem</p><p>Imagine:</p><figure><img loading="lazy" src="./assets/53b491076e5ca8162a.png" alt="Example or diagram from the original study notes"></figure><p>Every time a new payment method is added, this code changes.</p><p>Not maintainable.</p><p>Factory Solution</p><p>Interface</p><figure><img loading="lazy" src="./assets/29ebd8a6487fe6a81e.png" alt="Example or diagram from the original study notes"></figure><p>Implementations</p><figure><img loading="lazy" src="./assets/af319d8cd57b968f3f.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/a54d75d19c8639a480.png" alt="Example or diagram from the original study notes"></figure><p>Factory</p><figure><img loading="lazy" src="./assets/51d06afe3dcee681a9.png" alt="Example or diagram from the original study notes"></figure><p>Usage:</p><figure><img loading="lazy" src="./assets/1b760c2134450f3932.png" alt="Example or diagram from the original study notes"></figure><p>Interview Questions</p><p>Q: Why Factory?</p><p>Because object creation can become complicated.</p><p>Examples:</p><p>Database providers</p><p>Payment gateways</p><p>Notification providers</p><p>Pros</p><p>✔ Encapsulates creation</p><p>✔ Easier to extend</p><p>✔ Less coupling</p><p>Cons</p><p>Extra classes</p><p>Sometimes overkill</p>','Purpose
The Factory Pattern creates objects without exposing the creation logic to the client.
Instead of:
you do:
The client doesn''t know which class is instantiated.
Problem
Imagine:
Every time a new payment method is added, this code changes.
Not maintainable.
Factory Solution
Interface
Implementations
Factory
Usage:
Interview Questions
Q: Why Factory?
Because object creation can become complicated.
Examples:
Database providers
Payment gateways
Notification providers
Pros
✔ Encapsulates creation
✔ Easier to extend
✔ Less coupling
Cons
Extra classes
Sometimes overkill',9);
INSERT INTO lessons VALUES ('m9-l4','m9',2,'Strategy Pattern','<p>Purpose</p><p>Allows changing an algorithm at runtime.</p><p>Instead of:</p><figure><img loading="lazy" src="./assets/e3610b9900aa65d38b.png" alt="Example or diagram from the original study notes"></figure><p>Each algorithm becomes its own class.</p><p>Interface</p><figure><img loading="lazy" src="./assets/a8816baae146b2b4ef.png" alt="Example or diagram from the original study notes"></figure><p>Strategies</p><figure><img loading="lazy" src="./assets/7a70f96d04cc4014a5.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/39667d5d0482423486.png" alt="Example or diagram from the original study notes"></figure><p>Context</p><figure><img loading="lazy" src="./assets/d9479bb822830db7e6.png" alt="Example or diagram from the original study notes"></figure><p>Usage</p><figure><img loading="lazy" src="./assets/50b2fb37960f0fa87b.png" alt="Example or diagram from the original study notes"></figure><p>Real-world examples</p><p>Tax calculations</p><p>Discounts</p><p>Shipping</p><p>Authentication providers</p><p>Interview Question</p><p>Difference between Strategy and Factory?</p><p>Factory creates objects.</p><p>Strategy changes behavior.</p>','Purpose
Allows changing an algorithm at runtime.
Instead of:
Each algorithm becomes its own class.
Interface
Strategies
Context
Usage
Real-world examples
Tax calculations
Discounts
Shipping
Authentication providers
Interview Question
Difference between Strategy and Factory?
Factory creates objects.
Strategy changes behavior.',6);
INSERT INTO lessons VALUES ('m9-l5','m9',3,'Decorator Pattern','<p>Purpose</p><p>Adds functionality without modifying existing code.</p><p>Without Decorator</p><figure><img loading="lazy" src="./assets/5b14f7e2c3d3b8e62d.png" alt="Example or diagram from the original study notes"></figure><p>Class explosion.</p><p>Decorator solves this.</p><p>Interface</p><figure><img loading="lazy" src="./assets/7035a2d157b62b3b88.png" alt="Example or diagram from the original study notes"></figure><p>Base</p><figure><img loading="lazy" src="./assets/29e57aa9639f012997.png" alt="Example or diagram from the original study notes"></figure><p>Decorator</p><figure><img loading="lazy" src="./assets/57923d2734de6f7743.png" alt="Example or diagram from the original study notes"></figure><p>Usage</p><figure><img loading="lazy" src="./assets/dd841cf4f48bd063b0.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/67f4fbde496e63ff3d.png" alt="Example or diagram from the original study notes"></figure><p>Real-world</p><p>ASP.NET Core middleware is a classic Decorator.</p><p>Interview Question</p><p>Difference between Decorator and Inheritance?</p><p>Decorator composes behavior dynamically.</p><p>Inheritance is static.</p>','Purpose
Adds functionality without modifying existing code.
Without Decorator
Class explosion.
Decorator solves this.
Interface
Base
Decorator
Usage
Output
Real-world
ASP.NET Core middleware is a classic Decorator.
Interview Question
Difference between Decorator and Inheritance?
Decorator composes behavior dynamically.
Inheritance is static.',6);
INSERT INTO lessons VALUES ('m9-l6','m9',4,'Mediator Pattern','<p>Purpose</p><p>Objects communicate through a mediator instead of directly.</p><p>Without Mediator</p><figure><img loading="lazy" src="./assets/83804959bb6e1333c0.png" alt="Example or diagram from the original study notes"></figure><p>Everything depends on everything.</p><p>Mediator</p><figure><img loading="lazy" src="./assets/72d0a414590a2087c6.png" alt="Example or diagram from the original study notes"></figure><p>Popular library:</p><p>MediatR</p><p>Example</p><p>Request</p><figure><img loading="lazy" src="./assets/5af689bc3047e4c03a.png" alt="Example or diagram from the original study notes"></figure><p>Handler</p><figure><img loading="lazy" src="./assets/6813ce6f7928e408e3.png" alt="Example or diagram from the original study notes"></figure><p>Controller</p><figure><img loading="lazy" src="./assets/6041ce25646822670f.png" alt="Example or diagram from the original study notes"></figure><p>Benefits</p><p>Loose coupling</p><p>Easier testing</p><p>CQRS friendly</p>','Purpose
Objects communicate through a mediator instead of directly.
Without Mediator
Everything depends on everything.
Mediator
Popular library:
MediatR
Example
Request
Handler
Controller
Benefits
Loose coupling
Easier testing
CQRS friendly',5);
INSERT INTO lessons VALUES ('m9-l7','m9',5,'CQRS','<p>(Command Query Responsibility Segregation)</p><p>Idea</p><p>Separate:</p><p>Commands</p><figure><img loading="lazy" src="./assets/e6b22a88f41c5cf39f.png" alt="Example or diagram from the original study notes"></figure><p>from</p><p>Queries</p><figure><img loading="lazy" src="./assets/7e8fd2e9bdd40c84ec.png" alt="Example or diagram from the original study notes"></figure><p>Instead of</p><figure><img loading="lazy" src="./assets/385ce49e85643ac131.png" alt="Example or diagram from the original study notes"></figure><p>you have</p><figure><img loading="lazy" src="./assets/6facf3556f19edf456.png" alt="Example or diagram from the original study notes"></figure><p>Each has its own handler.</p><p>Benefits</p><p>Easier scaling</p><p>Better performance</p><p>Cleaner code</p><p>When to use</p><p>Large systems</p><p>Microservices</p><p>High read/write traffic</p><p>Don&#x27;t use</p><p>Simple CRUD applications.</p><p>Interview Tip</p><p>CQRS does not require Event Sourcing.</p><p>Many people confuse them.</p>','(Command Query Responsibility Segregation)
Idea
Separate:
Commands
from
Queries
Instead of
you have
Each has its own handler.
Benefits
Easier scaling
Better performance
Cleaner code
When to use
Large systems
Microservices
High read/write traffic
Don''t use
Simple CRUD applications.
Interview Tip
CQRS does not require Event Sourcing.
Many people confuse them.',4);
INSERT INTO lessons VALUES ('m9-l8','m9',6,'Repository Pattern','<p>Purpose</p><p>Hide data access.</p><p>Instead of</p><figure><img loading="lazy" src="./assets/568b1b6de6f97da181.png" alt="Example or diagram from the original study notes"></figure><p>throughout your application,</p><p>use</p><figure><img loading="lazy" src="./assets/5d598c38a7187e5517.png" alt="Example or diagram from the original study notes"></figure><p>Interface</p><figure><img loading="lazy" src="./assets/2f7850eec00ce33f48.png" alt="Example or diagram from the original study notes"></figure><p>Implementation</p><figure><img loading="lazy" src="./assets/13c63b4c5c6bd1eae9.png" alt="Example or diagram from the original study notes"></figure><p>Interview Question</p><p>Should EF Core always use Repository?</p><p>Usually no.</p><p>DbContext already implements Repository and Unit of Work.</p><p>Custom repositories are useful when:</p><p>Business queries become complex</p><p>Multiple data sources exist</p><p>You want persistence abstraction</p>','Purpose
Hide data access.
Instead of
throughout your application,
use
Interface
Implementation
Interview Question
Should EF Core always use Repository?
Usually no.
DbContext already implements Repository and Unit of Work.
Custom repositories are useful when:
Business queries become complex
Multiple data sources exist
You want persistence abstraction',4);
INSERT INTO lessons VALUES ('m9-l9','m9',7,'Unit of Work','<p>Purpose</p><p>Treat multiple database operations as one transaction.</p><p>Without</p><figure><img loading="lazy" src="./assets/7e14584e986aa55036.png" alt="Example or diagram from the original study notes"></figure><p>If Payment fails</p><p>Customer already exists.</p><p>Bad.</p><p>With Unit of Work</p><figure><img loading="lazy" src="./assets/5ee5091b4d49fa1169.png" alt="Example or diagram from the original study notes"></figure><p>If one fails</p><p>Rollback.</p><p>EF Core</p><figure><img loading="lazy" src="./assets/747dc4ac1ee8ee7dbc.png" alt="Example or diagram from the original study notes"></figure><p>Interview Question</p><p>Does EF Core implement Unit of Work?</p><p>Yes.</p><p>DbContext is already a Unit of Work.</p>','Purpose
Treat multiple database operations as one transaction.
Without
If Payment fails
Customer already exists.
Bad.
With Unit of Work
If one fails
Rollback.
EF Core
Interview Question
Does EF Core implement Unit of Work?
Yes.
DbContext is already a Unit of Work.',3);
INSERT INTO lessons VALUES ('m9-l10','m9',8,'Dependency Injection (DI)','<p>Purpose</p><p>Provide dependencies instead of creating them inside a class.</p><p>Bad</p><figure><img loading="lazy" src="./assets/a207d548b90dee35b7.png" alt="Example or diagram from the original study notes"></figure><p>Good</p><figure><img loading="lazy" src="./assets/b7823915ed27df5800.png" alt="Example or diagram from the original study notes"></figure><p>Registration</p><figure><img loading="lazy" src="./assets/cb3c11264140a6f1dd.png" alt="Example or diagram from the original study notes"></figure><p>Lifetimes</p><div class="tablewrap"><table><tr><td>Lifetime</td><td>Description</td><td>Example</td></tr><tr><td>Singleton</td><td>One instance for the app</td><td>Logger</td></tr><tr><td>Scoped</td><td>One per HTTP request</td><td>DbContext</td></tr><tr><td>Transient</td><td>New instance every time</td><td>Lightweight services</td></tr></table></div><p>Benefits</p><p>Loose coupling</p><p>Easier unit testing</p><p>Better maintainability</p>','Purpose
Provide dependencies instead of creating them inside a class.
Bad
Good
Registration
Lifetimes
Lifetime | Description | Example
Singleton | One instance for the app | Logger
Scoped | One per HTTP request | DbContext
Transient | New instance every time | Lightweight services
Benefits
Loose coupling
Easier unit testing
Better maintainability',3);
INSERT INTO lessons VALUES ('m9-l11','m9',9,'Adapter Pattern','<p>Purpose</p><p>Allows incompatible interfaces to work together.</p><p>Suppose your code expects:</p><figure><img loading="lazy" src="./assets/647c437cab358711b0.png" alt="Example or diagram from the original study notes"></figure><p>But a third-party API exposes:</p><figure><img loading="lazy" src="./assets/4e66ddae16702492f3.png" alt="Example or diagram from the original study notes"></figure><p>Instead of modifying the legacy code, create an adapter:</p><figure><img loading="lazy" src="./assets/22920ad42a08072574.png" alt="Example or diagram from the original study notes"></figure><p>Now your application uses the expected interface:</p><figure><img loading="lazy" src="./assets/e29db97a6324f3c393.png" alt="Example or diagram from the original study notes"></figure>','Purpose
Allows incompatible interfaces to work together.
Suppose your code expects:
But a third-party API exposes:
Instead of modifying the legacy code, create an adapter:
Now your application uses the expected interface:',4);
INSERT INTO lessons VALUES ('m9-l12','m9',10,'Common Interview Questions','<p>When would you choose Strategy over Factory?</p><p>Factory creates the appropriate object.</p><p>Strategy selects the appropriate algorithm or behavior.</p><p>Why is ASP.NET Core Middleware considered a Decorator?</p><p>Each middleware wraps the next one in the pipeline, adding behavior before and/or after delegating.</p><p>Is Repository necessary with EF Core?</p><p>Not always. DbContext already provides Repository and Unit of Work patterns. Add repositories only when they provide meaningful abstraction or encapsulate complex queries.</p><p>Can CQRS exist without Event Sourcing?</p><p>Yes. CQRS is about separating reads and writes; Event Sourcing is a persistence strategy that can complement CQRS but is not required.</p><p>Why is Dependency Injection important?</p><p>It reduces coupling, improves testability through mocking, and centralizes object creation and lifetime management.</p><p>What is the difference between Adapter and Decorator?</p><p>Adapter changes an interface so existing code can use it.</p><p>Decorator preserves the interface but adds new behavior.</p>','When would you choose Strategy over Factory?
Factory creates the appropriate object.
Strategy selects the appropriate algorithm or behavior.
Why is ASP.NET Core Middleware considered a Decorator?
Each middleware wraps the next one in the pipeline, adding behavior before and/or after delegating.
Is Repository necessary with EF Core?
Not always. DbContext already provides Repository and Unit of Work patterns. Add repositories only when they provide meaningful abstraction or encapsulate complex queries.
Can CQRS exist without Event Sourcing?
Yes. CQRS is about separating reads and writes; Event Sourcing is a persistence strategy that can complement CQRS but is not required.
Why is Dependency Injection important?
It reduces coupling, improves testability through mocking, and centralizes object creation and lifetime management.
What is the difference between Adapter and Decorator?
Adapter changes an interface so existing code can use it.
Decorator preserves the interface but adds new behavior.',2);
INSERT INTO lessons VALUES ('m9-l13','m9',11,'Lead-Level Advice','<p>For a Lead .NET interview, don&#x27;t stop at definitions. Explain:</p><p>Why the pattern solves a problem.</p><p>When you would use it.</p><p>When you would avoid it, since overusing patterns can make systems unnecessarily complex.</p><p>How it fits into modern ASP.NET Core applications. For example:</p><p>Factory for selecting payment or storage providers.</p><p>Strategy for pricing, tax, or validation rules.</p><p>Decorator for logging, caching, retries, and middleware.</p><p>Mediator with CQRS for separating commands and queries in large applications.</p><p>Repository and Unit of Work with EF Core where they add value.</p><p>Dependency Injection through the built-in ASP.NET Core container.</p><p>Adapter when integrating legacy systems or third-party APIs.</p><p>Being able to discuss these trade-offs is often what distinguishes a Lead developer from someone who simply knows the pattern names.</p>','For a Lead .NET interview, don''t stop at definitions. Explain:
Why the pattern solves a problem.
When you would use it.
When you would avoid it, since overusing patterns can make systems unnecessarily complex.
How it fits into modern ASP.NET Core applications. For example:
Factory for selecting payment or storage providers.
Strategy for pricing, tax, or validation rules.
Decorator for logging, caching, retries, and middleware.
Mediator with CQRS for separating commands and queries in large applications.
Repository and Unit of Work with EF Core where they add value.
Dependency Injection through the built-in ASP.NET Core container.
Adapter when integrating legacy systems or third-party APIs.
Being able to discuss these trade-offs is often what distinguishes a Lead developer from someone who simply knows the pattern names.',2);
INSERT INTO modules VALUES ('m10',9,'SOLID Principles','Maintainable object-oriented design','shield','10-SOLID(1).docx');
INSERT INTO lessons VALUES ('m10-l2','m10',0,'SOLID','<p>This is one of the most common interview topics for Lead .NET developers. Interviewers often show you a piece of code and ask:</p><p>&quot;Which SOLID principle is violated here?&quot;</p><p>You should be able to identify the problem, explain why it&#x27;s a problem, and propose a better design.</p>','This is one of the most common interview topics for Lead .NET developers. Interviewers often show you a piece of code and ask:
"Which SOLID principle is violated here?"
You should be able to identify the problem, explain why it''s a problem, and propose a better design.',2);
INSERT INTO lessons VALUES ('m10-l3','m10',1,'What is SOLID?','<p>SOLID is a set of five object-oriented design principles introduced by Robert C. Martin (&quot;Uncle Bob&quot;) that help create software that is:</p><p>Easier to maintain</p><p>Easier to test</p><p>Easier to extend</p><p>Less coupled</p><p>More reusable</p><p>The five principles are:</p><p>Single Responsibility Principle (SRP)</p><p>Open/Closed Principle (OCP)</p><p>Liskov Substitution Principle (LSP)</p><p>Interface Segregation Principle (ISP)</p><p>Dependency Inversion Principle (DIP)</p>','SOLID is a set of five object-oriented design principles introduced by Robert C. Martin ("Uncle Bob") that help create software that is:
Easier to maintain
Easier to test
Easier to extend
Less coupled
More reusable
The five principles are:
Single Responsibility Principle (SRP)
Open/Closed Principle (OCP)
Liskov Substitution Principle (LSP)
Interface Segregation Principle (ISP)
Dependency Inversion Principle (DIP)',2);
INSERT INTO lessons VALUES ('m10-l4','m10',2,'Single Responsibility Principle (SRP)','<p>A class should have only one reason to change.</p><p>A class should perform one job.</p><p>Bad Example</p><figure><img loading="lazy" src="./assets/998dc73223adc49107.png" alt="Example or diagram from the original study notes"></figure><p>This class has three responsibilities:</p><p>Database</p><p>Email</p><p>Logging</p><p>If email changes, this class changes.</p><p>If logging changes, this class changes.</p><p>If persistence changes, this class changes.</p><p>Violation of SRP.</p><p>Better</p><figure><img loading="lazy" src="./assets/e3804760ff6b072687.png" alt="Example or diagram from the original study notes"></figure><p>Separate classes:</p><figure><img loading="lazy" src="./assets/553c029e8c3da39cef.png" alt="Example or diagram from the original study notes"></figure><p>Each has one responsibility.</p><p>Interview Question</p><p>Q</p><p>Why is SRP useful?</p><p>Answer</p><p>Because each class changes for only one reason, making maintenance easier and reducing side effects.</p>','A class should have only one reason to change.
A class should perform one job.
Bad Example
This class has three responsibilities:
Database
Email
Logging
If email changes, this class changes.
If logging changes, this class changes.
If persistence changes, this class changes.
Violation of SRP.
Better
Separate classes:
Each has one responsibility.
Interview Question
Q
Why is SRP useful?
Answer
Because each class changes for only one reason, making maintenance easier and reducing side effects.',3);
INSERT INTO lessons VALUES ('m10-l5','m10',3,'Open/Closed Principle (OCP)','<p>Software should be open for extension but closed for modification.</p><p>Instead of modifying existing code every time requirements change, extend it.</p><p>Bad Example</p><figure><img loading="lazy" src="./assets/62cea030d32821dd04.png" alt="Example or diagram from the original study notes"></figure><p>Every new customer type requires changing this method.</p><p>Violation.</p><p>Better</p><figure><img loading="lazy" src="./assets/c0e2842cfaa9093b8a.png" alt="Example or diagram from the original study notes"></figure><p>Regular</p><figure><img loading="lazy" src="./assets/cd5980b7f99501f00e.png" alt="Example or diagram from the original study notes"></figure><p>Premium</p><figure><img loading="lazy" src="./assets/1a95034094b04f9785.png" alt="Example or diagram from the original study notes"></figure><p>VIP</p><figure><img loading="lazy" src="./assets/187af63d53fba8df3d.png" alt="Example or diagram from the original study notes"></figure><p>Now new discounts are added without modifying existing code.</p><p>Interview Question</p><p>Why is this OCP?</p><p>Because existing classes remain unchanged while new behavior is added through new implementations.</p>','Software should be open for extension but closed for modification.
Instead of modifying existing code every time requirements change, extend it.
Bad Example
Every new customer type requires changing this method.
Violation.
Better
Regular
Premium
VIP
Now new discounts are added without modifying existing code.
Interview Question
Why is this OCP?
Because existing classes remain unchanged while new behavior is added through new implementations.',5);
INSERT INTO lessons VALUES ('m10-l6','m10',4,'Liskov Substitution Principle (LSP)','<p>Derived classes should be replaceable for their base classes.</p><p>If a subclass changes expected behavior, LSP is violated.</p><p>Classic Example</p><figure><img loading="lazy" src="./assets/e8a2c8be2ab8a250b5.png" alt="Example or diagram from the original study notes"></figure><p>Problem:</p><figure><img loading="lazy" src="./assets/d22f967e12ab031481.png" alt="Example or diagram from the original study notes"></figure><p>Boom.</p><p>The derived class doesn&#x27;t behave like the base class.</p><p>Violation.</p><p>Better</p><figure><img loading="lazy" src="./assets/859d835deb71350090.png" alt="Example or diagram from the original study notes"></figure><p>Now only birds that fly implement IFlyingBird.</p><p>Interview Question</p><p>Why is throwing NotImplementedException usually an LSP violation?</p><p>Because callers expect all Bird objects to support Fly(), but some subclasses break that contract.</p>','Derived classes should be replaceable for their base classes.
If a subclass changes expected behavior, LSP is violated.
Classic Example
Problem:
Boom.
The derived class doesn''t behave like the base class.
Violation.
Better
Now only birds that fly implement IFlyingBird.
Interview Question
Why is throwing NotImplementedException usually an LSP violation?
Because callers expect all Bird objects to support Fly(), but some subclasses break that contract.',3);
INSERT INTO lessons VALUES ('m10-l7','m10',5,'Interface Segregation Principle (ISP)','<p>Clients should not depend on methods they don&#x27;t use.</p><p>Don&#x27;t build huge interfaces.</p><p>Bad Example</p><figure><img loading="lazy" src="./assets/af888f75ae97294bb5.png" alt="Example or diagram from the original study notes"></figure><p>Robot</p><figure><img loading="lazy" src="./assets/69db52acfe04e2a75d.png" alt="Example or diagram from the original study notes"></figure><p>Robot doesn&#x27;t eat or sleep.</p><p>Violation.</p><p>Better</p><figure><img loading="lazy" src="./assets/b84929cdcb46b01e0d.png" alt="Example or diagram from the original study notes"></figure><p>Robot</p><figure><img loading="lazy" src="./assets/a7b6670d3ceeaf646b.png" alt="Example or diagram from the original study notes"></figure><p>Human</p><p>8/11/2026</p><figure><img loading="lazy" src="./assets/34d804e7eb3c1bdbff.png" alt="Example or diagram from the original study notes"></figure><p>Much cleaner.</p><p>Interview Question</p><p>How do you recognize an ISP violation?</p><p>If many implementations contain:</p><figure><img loading="lazy" src="./assets/58346d22c38f50005c.png" alt="Example or diagram from the original study notes"></figure><p>or empty methods, the interface is probably too large.</p>','Clients should not depend on methods they don''t use.
Don''t build huge interfaces.
Bad Example
Robot
Robot doesn''t eat or sleep.
Violation.
Better
Robot
Human
8/11/2026
Much cleaner.
Interview Question
How do you recognize an ISP violation?
If many implementations contain:
or empty methods, the interface is probably too large.',6);
INSERT INTO lessons VALUES ('m10-l8','m10',6,'Dependency Inversion Principle (DIP)','<p>High-level modules should depend on abstractions, not concrete classes.</p><p>This is one of the most important principles in modern ASP.NET Core because it enables Dependency Injection.</p><p>Bad Example</p><figure><img loading="lazy" src="./assets/36fad072796243e1e3.png" alt="Example or diagram from the original study notes"></figure><p>Problems:</p><p>Tight coupling</p><p>Can&#x27;t mock</p><p>Can&#x27;t swap databases</p><p>Hard to test</p><p>Better</p><figure><img loading="lazy" src="./assets/f3d0f4c76e728e5488.png" alt="Example or diagram from the original study notes"></figure><p>Implementation</p><figure><img loading="lazy" src="./assets/503af3d2bcf2e04f0c.png" alt="Example or diagram from the original study notes"></figure><p>Service</p><figure><img loading="lazy" src="./assets/ea8608cfe6232c4422.png" alt="Example or diagram from the original study notes"></figure><p>Registration</p><figure><img loading="lazy" src="./assets/141bfe2cdb386acdba.png" alt="Example or diagram from the original study notes"></figure><p>Now:</p><p>Easy to test</p><p>Easy to replace</p><p>Loose coupling</p><p>Interview Question</p><p>Why is DIP essential for unit testing?</p><p>Because you can inject a mock or fake implementation instead of a real database dependency.</p>','High-level modules should depend on abstractions, not concrete classes.
This is one of the most important principles in modern ASP.NET Core because it enables Dependency Injection.
Bad Example
Problems:
Tight coupling
Can''t mock
Can''t swap databases
Hard to test
Better
Implementation
Service
Registration
Now:
Easy to test
Easy to replace
Loose coupling
Interview Question
Why is DIP essential for unit testing?
Because you can inject a mock or fake implementation instead of a real database dependency.',5);
INSERT INTO lessons VALUES ('m10-l9','m10',7,'How Interviewers Ask About SOLID','<p>Example 1</p><figure><img loading="lazy" src="./assets/07579bcce628fab5ac.png" alt="Example or diagram from the original study notes"></figure><p>Question:</p><p>Which SOLID principle is violated?</p><p>Answer:</p><p>Dependency Inversion Principle (DIP). OrderService depends on a concrete EmailService instead of an abstraction.</p><p>Example 2</p><figure><img loading="lazy" src="./assets/74acf580f100563f99.png" alt="Example or diagram from the original study notes"></figure><p>Answer:</p><p>Single Responsibility Principle (SRP). The class handles persistence, printing, and email.</p><p>Example 3</p><figure><img loading="lazy" src="./assets/56a21f5b9fc427f5dd.png" alt="Example or diagram from the original study notes"></figure><p>Answer:</p><p>Open/Closed Principle (OCP). Every new payment type requires modifying the existing switch. A strategy pattern would allow new payment methods without changing existing code.</p><p>Example 4</p><figure><img loading="lazy" src="./assets/262d80db81fb0ff6a8.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/348be500f6f9d6e951.png" alt="Example or diagram from the original study notes"></figure><p>Answer:</p><p>This violates both the Interface Segregation Principle (ISP), because the interface forces unrelated behavior, and the Liskov Substitution Principle (LSP), because Fish cannot fulfill the expected contract of IAnimal.</p>','Example 1
Question:
Which SOLID principle is violated?
Answer:
Dependency Inversion Principle (DIP). OrderService depends on a concrete EmailService instead of an abstraction.
Example 2
Answer:
Single Responsibility Principle (SRP). The class handles persistence, printing, and email.
Example 3
Answer:
Open/Closed Principle (OCP). Every new payment type requires modifying the existing switch. A strategy pattern would allow new payment methods without changing existing code.
Example 4
Answer:
This violates both the Interface Segregation Principle (ISP), because the interface forces unrelated behavior, and the Liskov Substitution Principle (LSP), because Fish cannot fulfill the expected contract of IAnimal.',6);
INSERT INTO lessons VALUES ('m10-l10','m10',8,'SOLID and Design Patterns','<p>Many design patterns exist to help apply SOLID principles:</p><div class="tablewrap"><table><tr><td>SOLID Principle</td><td>Common Design Patterns</td></tr><tr><td>SRP</td><td>Repository, Service Layer</td></tr><tr><td>OCP</td><td>Strategy, Factory, Decorator</td></tr><tr><td>LSP</td><td>Polymorphism, Proper Inheritance</td></tr><tr><td>ISP</td><td>Small, focused interfaces</td></tr><tr><td>DIP</td><td>Dependency Injection, IoC Container</td></tr></table></div><p>Interview Tips for a .NET Lead</p><p>When asked to identify a SOLID violation:</p><p>Identify the violated principle (e.g., &quot;This violates SRP.&quot;).</p><p>Explain why (e.g., &quot;The class has multiple reasons to change.&quot;).</p><p>Describe the impact (harder to test, tightly coupled, difficult to maintain).</p><p>Suggest a refactoring, such as extracting responsibilities, introducing interfaces, or applying a design pattern like Strategy or Dependency Injection.</p><p>Senior and Lead interviews typically value your reasoning and ability to improve the design more than simply naming the principle.</p>','Many design patterns exist to help apply SOLID principles:
SOLID Principle | Common Design Patterns
SRP | Repository, Service Layer
OCP | Strategy, Factory, Decorator
LSP | Polymorphism, Proper Inheritance
ISP | Small, focused interfaces
DIP | Dependency Injection, IoC Container
Interview Tips for a .NET Lead
When asked to identify a SOLID violation:
Identify the violated principle (e.g., "This violates SRP.").
Explain why (e.g., "The class has multiple reasons to change.").
Describe the impact (harder to test, tightly coupled, difficult to maintain).
Suggest a refactoring, such as extracting responsibilities, introducing interfaces, or applying a design pattern like Strategy or Dependency Injection.
Senior and Lead interviews typically value your reasoning and ability to improve the design more than simply naming the principle.',2);
INSERT INTO modules VALUES ('m11',10,'Leadership & Behavioral','Technical leadership and STAR interview technique','users','11-Leadership and Behaivoral Questions(1).docx');
INSERT INTO lessons VALUES ('m11-l2','m11',0,'Leadership and Behavioral Questions','<p>These are some of the most common questions for a .NET Lead Developer interview at companies like TransUnion, Microsoft, Amazon, Citi, and Oracle.</p><p>For leadership and behavioral interviews, interviewers are evaluating:</p><p>Technical leadership</p><p>Communication</p><p>Decision making</p><p>Ownership</p><p>Conflict resolution</p><p>Business thinking</p><p>Mentoring ability</p><p>The best answers include real examples and show measurable results.</p>','These are some of the most common questions for a .NET Lead Developer interview at companies like TransUnion, Microsoft, Amazon, Citi, and Oracle.
For leadership and behavioral interviews, interviewers are evaluating:
Technical leadership
Communication
Decision making
Ownership
Conflict resolution
Business thinking
Mentoring ability
The best answers include real examples and show measurable results.',2);
INSERT INTO lessons VALUES ('m11-l4','m11',1,'How do you mentor junior developers?','<p>What they&#x27;re looking for</p><p>Can you grow other engineers instead of just writing code?</p><p>Good answer</p><p>I believe mentoring is a combination of teaching, coaching, and gradually increasing responsibility.</p><p>I usually start by understanding the developer&#x27;s current skill level. Then I pair program with them, explain not only what we&#x27;re building but why we&#x27;re building it that way.</p><p>During code reviews, instead of simply pointing out mistakes, I explain the reasoning behind best practices. I also encourage them to solve problems independently before asking for help.</p><p>I like assigning progressively more challenging tasks so they build confidence while still having support.</p><p>Example</p><p>Situation:<br>A junior developer had only six months of experience.</p><p>Action:</p><p>Weekly one-on-one sessions</p><p>Pair programming</p><p>Architecture walkthroughs</p><p>Small feature ownership</p><p>Result:<br>Within six months, they were independently delivering production features with minimal supervision.</p>','What they''re looking for
Can you grow other engineers instead of just writing code?
Good answer
I believe mentoring is a combination of teaching, coaching, and gradually increasing responsibility.
I usually start by understanding the developer''s current skill level. Then I pair program with them, explain not only what we''re building but why we''re building it that way.
During code reviews, instead of simply pointing out mistakes, I explain the reasoning behind best practices. I also encourage them to solve problems independently before asking for help.
I like assigning progressively more challenging tasks so they build confidence while still having support.
Example
Situation:
A junior developer had only six months of experience.
Action:
Weekly one-on-one sessions
Pair programming
Architecture walkthroughs
Small feature ownership
Result:
Within six months, they were independently delivering production features with minimal supervision.',2);
INSERT INTO lessons VALUES ('m11-l5','m11',2,'How do you perform code reviews?','<p>Good answer</p><p>I focus on:</p><p>correctness</p><p>readability</p><p>maintainability</p><p>security</p><p>performance</p><p>testability</p><p>I avoid reviewing based on personal coding preferences.</p><p>Instead of saying:</p><p>This is wrong.</p><p>I say:</p><p>Could we simplify this using a Strategy pattern? It would make future extensions easier.</p><p>I also praise good code.</p><p>A review shouldn&#x27;t only point out mistakes.</p><p>Example checklist</p><p>✅ Naming</p><p>✅ SOLID</p><p>✅ Error handling</p><p>✅ Logging</p><p>✅ Unit tests</p><p>✅ Performance</p><p>✅ Security</p><p>✅ Maintainability</p>','Good answer
I focus on:
correctness
readability
maintainability
security
performance
testability
I avoid reviewing based on personal coding preferences.
Instead of saying:
This is wrong.
I say:
Could we simplify this using a Strategy pattern? It would make future extensions easier.
I also praise good code.
A review shouldn''t only point out mistakes.
Example checklist
✅ Naming
✅ SOLID
✅ Error handling
✅ Logging
✅ Unit tests
✅ Performance
✅ Security
✅ Maintainability',2);
INSERT INTO lessons VALUES ('m11-l6','m11',3,'How do you resolve conflicts?','<p>Good answer</p><p>I try to separate people from technical decisions.</p><p>When two developers disagree:</p><p>Listen to both sides.</p><p>Understand the trade-offs.</p><p>Base decisions on business goals.</p><p>Use data when possible.</p><p>Reach consensus.</p><p>If consensus isn&#x27;t possible, I make the decision and explain the reasoning.</p><p>Example</p><p>Developer A wanted microservices.</p><p>Developer B wanted a monolith.</p><p>Instead of arguing:</p><p>We evaluated:</p><p>team size</p><p>deployment complexity</p><p>expected growth</p><p>operational cost</p><p>The project was small.</p><p>We chose a modular monolith.</p><p>The team delivered months earlier than expected.</p>','Good answer
I try to separate people from technical decisions.
When two developers disagree:
Listen to both sides.
Understand the trade-offs.
Base decisions on business goals.
Use data when possible.
Reach consensus.
If consensus isn''t possible, I make the decision and explain the reasoning.
Example
Developer A wanted microservices.
Developer B wanted a monolith.
Instead of arguing:
We evaluated:
team size
deployment complexity
expected growth
operational cost
The project was small.
We chose a modular monolith.
The team delivered months earlier than expected.',2);
INSERT INTO lessons VALUES ('m11-l7','m11',4,'How do you estimate work?','<p>Good answer</p><p>I avoid estimating individual coding tasks in isolation.</p><p>I break work into:</p><p>analysis</p><p>development</p><p>testing</p><p>code review</p><p>deployment</p><p>contingency</p><p>I also identify risks and unknowns.</p><p>If requirements are unclear, I communicate that the estimate is a range rather than a fixed commitment.</p><p>Example</p><p>Instead of saying:</p><p>This takes 5 days.</p><p>I say:</p><p>Development: 3 days</p><p>Testing: 1 day</p><p>Deployment: 1 day</p><p>Risk buffer: 20%</p><p>Estimated total: 6 days</p>','Good answer
I avoid estimating individual coding tasks in isolation.
I break work into:
analysis
development
testing
code review
deployment
contingency
I also identify risks and unknowns.
If requirements are unclear, I communicate that the estimate is a range rather than a fixed commitment.
Example
Instead of saying:
This takes 5 days.
I say:
Development: 3 days
Testing: 1 day
Deployment: 1 day
Risk buffer: 20%
Estimated total: 6 days',2);
INSERT INTO lessons VALUES ('m11-l8','m11',5,'How do you deal with technical debt?','<p>Good answer</p><p>Not all technical debt is bad.</p><p>Sometimes taking shortcuts is a business decision.</p><p>The problem is unmanaged technical debt.</p><p>I usually:</p><p>document it</p><p>prioritize it</p><p>measure its impact</p><p>address it incrementally</p><p>I try to reserve part of every sprint for technical improvements.</p><p>Example</p><p>Legacy API</p><p>Problems:</p><p>duplicated code</p><p>no unit tests</p><p>long deployment times</p><p>Instead of rewriting everything:</p><p>Each sprint we improved one module.</p><p>Within six months:</p><p>fewer bugs</p><p>faster deployments</p><p>easier onboarding</p>','Good answer
Not all technical debt is bad.
Sometimes taking shortcuts is a business decision.
The problem is unmanaged technical debt.
I usually:
document it
prioritize it
measure its impact
address it incrementally
I try to reserve part of every sprint for technical improvements.
Example
Legacy API
Problems:
duplicated code
no unit tests
long deployment times
Instead of rewriting everything:
Each sprint we improved one module.
Within six months:
fewer bugs
faster deployments
easier onboarding',2);
INSERT INTO lessons VALUES ('m11-l9','m11',6,'How do you convince management to refactor?','<p>Managers care about business value.</p><p>Don&#x27;t say:</p><p>&quot;We need cleaner code.&quot;</p><p>Say:</p><p>&quot;This module causes 40% of our production bugs.&quot;</p><p>or</p><p>&quot;Developers spend two days implementing changes that should take two hours.&quot;</p><p>Use metrics.</p><p>Example</p><p>Before refactoring:</p><p>Average feature time:<br>12 days</p><p>After:</p><p>6 days</p><p>Management approved additional refactoring because they saw measurable ROI.</p>','Managers care about business value.
Don''t say:
"We need cleaner code."
Say:
"This module causes 40% of our production bugs."
or
"Developers spend two days implementing changes that should take two hours."
Use metrics.
Example
Before refactoring:
Average feature time:
12 days
After:
6 days
Management approved additional refactoring because they saw measurable ROI.',2);
INSERT INTO lessons VALUES ('m11-l10','m11',7,'How do you balance deadlines vs quality?','<p>Good answer</p><p>Quality is not all-or-nothing.</p><p>I prioritize:</p><p>Must-have</p><p>security</p><p>correctness</p><p>testing</p><p>monitoring</p><p>Can postpone</p><p>cosmetic improvements</p><p>minor refactoring</p><p>code cleanup</p><p>If we must take shortcuts:</p><p>I document them and schedule follow-up work.</p>','Good answer
Quality is not all-or-nothing.
I prioritize:
Must-have
security
correctness
testing
monitoring
Can postpone
cosmetic improvements
minor refactoring
code cleanup
If we must take shortcuts:
I document them and schedule follow-up work.',2);
INSERT INTO lessons VALUES ('m11-l11','m11',8,'How do you improve team productivity?','<p>I focus on removing obstacles rather than asking people to work faster.</p><p>Examples:</p><p>automate deployments</p><p>improve CI/CD</p><p>reduce meetings</p><p>improve documentation</p><p>improve onboarding</p><p>establish coding standards</p><p>Example</p><p>CI builds took 45 minutes.</p><p>We optimized:</p><p>caching</p><p>parallel tests</p><p>Docker layers</p><p>Builds dropped to 12 minutes.</p><p>Developers received faster feedback.</p>','I focus on removing obstacles rather than asking people to work faster.
Examples:
automate deployments
improve CI/CD
reduce meetings
improve documentation
improve onboarding
establish coding standards
Example
CI builds took 45 minutes.
We optimized:
caching
parallel tests
Docker layers
Builds dropped to 12 minutes.
Developers received faster feedback.',2);
INSERT INTO lessons VALUES ('m11-l12','m11',9,'How do you coach poor performers?','<p>First, I identify the root cause.</p><p>Sometimes it&#x27;s:</p><p>unclear expectations</p><p>lack of experience</p><p>personal issues</p><p>poor communication</p><p>lack of motivation</p><p>I create a measurable improvement plan with regular feedback and support.</p><p>If performance doesn&#x27;t improve after coaching, I involve management according to company processes.</p><p>Example</p><p>A developer consistently missed deadlines.</p><p>We discovered they struggled with requirements analysis.</p><p>We introduced:</p><p>task breakdown sessions</p><p>mentoring</p><p>more frequent check-ins</p><p>Within two months, delivery became much more predictable.</p>','First, I identify the root cause.
Sometimes it''s:
unclear expectations
lack of experience
personal issues
poor communication
lack of motivation
I create a measurable improvement plan with regular feedback and support.
If performance doesn''t improve after coaching, I involve management according to company processes.
Example
A developer consistently missed deadlines.
We discovered they struggled with requirements analysis.
We introduced:
task breakdown sessions
mentoring
more frequent check-ins
Within two months, delivery became much more predictable.',2);
INSERT INTO lessons VALUES ('m11-l13','m11',10,'How do you introduce new technologies?','<p>Never because they&#x27;re fashionable.</p><p>I evaluate:</p><p>business value</p><p>learning curve</p><p>maintenance cost</p><p>community support</p><p>security</p><p>long-term viability</p><p>Then I propose a proof of concept before adopting it across the organization.</p><p>Example</p><p>Instead of migrating all services immediately to Minimal APIs:</p><p>We migrated one internal API.</p><p>Measured:</p><p>performance</p><p>deployment</p><p>developer feedback</p><p>Only then did we decide whether broader adoption made sense.</p>','Never because they''re fashionable.
I evaluate:
business value
learning curve
maintenance cost
community support
security
long-term viability
Then I propose a proof of concept before adopting it across the organization.
Example
Instead of migrating all services immediately to Minimal APIs:
We migrated one internal API.
Measured:
performance
deployment
developer feedback
Only then did we decide whether broader adoption made sense.',2);
INSERT INTO lessons VALUES ('m11-l15','m11',11,'Tell me about a production outage.','<p>Situation</p><p>A payment API started timing out during peak business hours after a new release.</p><p>Task</p><p>Restore service quickly while minimizing customer impact and determine the root cause.</p><p>Action</p><p>Declared the incident and coordinated the response.</p><p>Checked logs and monitoring dashboards.</p><p>Identified an inefficient database query introduced in the latest deployment.</p><p>Rolled back the release to restore service.</p><p>Optimized the query, added an index, and introduced performance tests to prevent recurrence.</p><p>Result</p><p>Service was restored within 30 minutes. Response times improved significantly, and similar issues were avoided in future releases.</p>','Situation
A payment API started timing out during peak business hours after a new release.
Task
Restore service quickly while minimizing customer impact and determine the root cause.
Action
Declared the incident and coordinated the response.
Checked logs and monitoring dashboards.
Identified an inefficient database query introduced in the latest deployment.
Rolled back the release to restore service.
Optimized the query, added an index, and introduced performance tests to prevent recurrence.
Result
Service was restored within 30 minutes. Response times improved significantly, and similar issues were avoided in future releases.',2);
INSERT INTO lessons VALUES ('m11-l16','m11',12,'Tell me about your biggest mistake.','<p>Interviewers value accountability more than perfection.</p><p>Situation</p><p>Early in my career, I underestimated the complexity of integrating with a third-party API.</p><p>Task</p><p>Deliver the integration within the agreed schedule.</p><p>Action</p><p>I communicated the risk as soon as I realized the estimate was no longer realistic, worked with stakeholders to re-prioritize features, and updated our estimation process to include technical spikes for uncertain work.</p><p>Result</p><p>The project was delivered with only a short delay, expectations were managed transparently, and future estimates became much more accurate.</p>','Interviewers value accountability more than perfection.
Situation
Early in my career, I underestimated the complexity of integrating with a third-party API.
Task
Deliver the integration within the agreed schedule.
Action
I communicated the risk as soon as I realized the estimate was no longer realistic, worked with stakeholders to re-prioritize features, and updated our estimation process to include technical spikes for uncertain work.
Result
The project was delivered with only a short delay, expectations were managed transparently, and future estimates became much more accurate.',2);
INSERT INTO lessons VALUES ('m11-l17','m11',13,'Tell me about a disagreement with an architect.','<p>Situation</p><p>An architect proposed breaking a relatively small application into many microservices.</p><p>Task</p><p>Evaluate whether the approach matched the project&#x27;s needs.</p><p>Action</p><p>I gathered data on deployment complexity, team size, operational overhead, and expected traffic. I proposed a modular monolith that could evolve into microservices later if required.</p><p>Result</p><p>The team delivered the solution faster, operational costs remained low, and the architecture left room for future growth.</p>','Situation
An architect proposed breaking a relatively small application into many microservices.
Task
Evaluate whether the approach matched the project''s needs.
Action
I gathered data on deployment complexity, team size, operational overhead, and expected traffic. I proposed a modular monolith that could evolve into microservices later if required.
Result
The team delivered the solution faster, operational costs remained low, and the architecture left room for future growth.',2);
INSERT INTO lessons VALUES ('m11-l18','m11',14,'Tell me about leading a migration.','<p>Situation</p><p>We needed to migrate a legacy .NET Framework application to ASP.NET Core with minimal downtime.</p><p>Task</p><p>Lead the migration while keeping the business operational.</p><p>Action</p><p>Assessed dependencies and risks.</p><p>Migrated incrementally rather than rewriting everything.</p><p>Added automated tests.</p><p>Used feature flags and phased deployments.</p><p>Monitored production closely after each release.</p><p>Result</p><p>The migration was completed with no major production outages, deployment frequency increased, and application performance improved.</p>','Situation
We needed to migrate a legacy .NET Framework application to ASP.NET Core with minimal downtime.
Task
Lead the migration while keeping the business operational.
Action
Assessed dependencies and risks.
Migrated incrementally rather than rewriting everything.
Added automated tests.
Used feature flags and phased deployments.
Monitored production closely after each release.
Result
The migration was completed with no major production outages, deployment frequency increased, and application performance improved.',2);
INSERT INTO lessons VALUES ('m11-l19','m11',15,'Tell me about influencing stakeholders.','<p>Situation</p><p>Business stakeholders wanted to deliver a new feature immediately, but the underlying component had become unstable due to accumulated technical debt.</p><p>Task</p><p>Gain agreement to invest time in improving the foundation without jeopardizing business goals.</p><p>Action</p><p>I presented data showing the high defect rate, the time lost fixing recurring issues, and how targeted refactoring would reduce future delivery time. I proposed a phased approach that balanced business priorities with technical improvements.</p><p>Result</p><p>Stakeholders approved the plan, feature delivery became more predictable, and production incidents related to that component decreased.</p>','Situation
Business stakeholders wanted to deliver a new feature immediately, but the underlying component had become unstable due to accumulated technical debt.
Task
Gain agreement to invest time in improving the foundation without jeopardizing business goals.
Action
I presented data showing the high defect rate, the time lost fixing recurring issues, and how targeted refactoring would reduce future delivery time. I proposed a phased approach that balanced business priorities with technical improvements.
Result
Stakeholders approved the plan, feature delivery became more predictable, and production incidents related to that component decreased.',2);
INSERT INTO lessons VALUES ('m11-l20','m11',16,'Tell me about delivering under pressure.','<p>Situation</p><p>A regulatory deadline required changes to multiple services within a very short timeframe.</p><p>Task</p><p>Coordinate the team to deliver on time without compromising critical quality standards.</p><p>Action</p><p>We prioritized mandatory requirements, divided work into parallel streams, held short daily coordination meetings, strengthened automated testing, and used staged deployments with rollback plans.</p><p>Result</p><p>The deadline was met, no critical production issues occurred, and the project was successfully audited.</p>','Situation
A regulatory deadline required changes to multiple services within a very short timeframe.
Task
Coordinate the team to deliver on time without compromising critical quality standards.
Action
We prioritized mandatory requirements, divided work into parallel streams, held short daily coordination meetings, strengthened automated testing, and used staged deployments with rollback plans.
Result
The deadline was met, no critical production issues occurred, and the project was successfully audited.',2);
INSERT INTO lessons VALUES ('m11-l21','m11',17,'Tell me about handling impossible deadlines.','<p>Situation</p><p>A requested delivery date was significantly shorter than what the team estimated.</p><p>Task</p><p>Find a way to meet business needs while being transparent about delivery risks.</p><p>Action</p><p>I worked with stakeholders to identify the minimum viable scope, deferred lower-priority features, presented multiple delivery options with associated risks, and kept communication frequent throughout the project.</p><p>Result</p><p>The most important functionality was delivered by the requested date, remaining features followed in later iterations, and stakeholders appreciated the transparency rather than receiving unrealistic commitments.</p>','Situation
A requested delivery date was significantly shorter than what the team estimated.
Task
Find a way to meet business needs while being transparent about delivery risks.
Action
I worked with stakeholders to identify the minimum viable scope, deferred lower-priority features, presented multiple delivery options with associated risks, and kept communication frequent throughout the project.
Result
The most important functionality was delivered by the requested date, remaining features followed in later iterations, and stakeholders appreciated the transparency rather than receiving unrealistic commitments.',2);
INSERT INTO lessons VALUES ('m11-l22','m11',18,'Tips for a Lead Developer Interview','<p>A strong Lead Developer doesn&#x27;t just explain technical concepts—they consistently demonstrate leadership behaviors. Throughout your answers, emphasize that you:</p><p>Communicate risks early rather than waiting for problems to grow.</p><p>Use data and measurable outcomes to support technical decisions.</p><p>Mentor and enable the team instead of solving every problem yourself.</p><p>Balance technical excellence with business priorities.</p><p>Take ownership of outcomes while giving credit to the team.</p><p>For behavioral questions, keep your responses concise (about 2–3 minutes each), follow the STAR structure, and, whenever possible, include measurable results such as reduced deployment time, fewer production incidents, improved performance, or faster feature delivery. These concrete outcomes make your examples much more convincing.</p>','A strong Lead Developer doesn''t just explain technical concepts—they consistently demonstrate leadership behaviors. Throughout your answers, emphasize that you:
Communicate risks early rather than waiting for problems to grow.
Use data and measurable outcomes to support technical decisions.
Mentor and enable the team instead of solving every problem yourself.
Balance technical excellence with business priorities.
Take ownership of outcomes while giving credit to the team.
For behavioral questions, keep your responses concise (about 2–3 minutes each), follow the STAR structure, and, whenever possible, include measurable results such as reduced deployment time, fewer production incidents, improved performance, or faster feature delivery. These concrete outcomes make your examples much more convincing.',2);
INSERT INTO modules VALUES ('m12',11,'Architecture & Coding','Architecture, DevOps, testing and security','terminal','12-Coding Questions(1).docx');
INSERT INTO lessons VALUES ('m12-l2','m12',0,'Coding Questions','<p>For a Lead .NET Developer interview, these are the topics where interviewers often expect more than definitions—they want you to explain why, when, and how you use them.</p>','For a Lead .NET Developer interview, these are the topics where interviewers often expect more than definitions—they want you to explain why, when, and how you use them.',2);
INSERT INTO lessons VALUES ('m12-l3','m12',1,'Clean Architecture','<p>One of the most common architecture questions.</p><p>Goal</p><p>Separate business logic from infrastructure so your application is:</p><p>easier to test</p><p>easier to maintain</p><p>independent of frameworks</p><p>independent of databases</p><p>independent of UI</p><p>Think of it as:</p><figure><img loading="lazy" src="./assets/efd7ca5441ed150290.png" alt="Example or diagram from the original study notes"></figure><p>The inner layers never depend on the outer ones.</p><p>Typical Layers</p><p>Domain</p><p>Contains only business rules.</p><figure><img loading="lazy" src="./assets/84310adbbd376e6621.png" alt="Example or diagram from the original study notes"></figure><p>No EF Core.</p><p>No SQL.</p><p>No Azure.</p><p>No HTTP.</p><p>Application</p><p>Contains use cases.</p><p>Examples</p><figure><img loading="lazy" src="./assets/af65113105854cdf9b.png" alt="Example or diagram from the original study notes"></figure><p>Uses interfaces defined in Domain.</p><p>Infrastructure</p><p>Contains implementation.</p><p>Examples</p><figure><img loading="lazy" src="./assets/61645bff53758e6a52.png" alt="Example or diagram from the original study notes"></figure><p>Implements interfaces.</p><p>Presentation</p><p>API</p><p>MVC</p><p>Blazor</p><p>React Backend</p><p>Minimal APIs</p><p>Dependency Rule</p><p>Dependencies always point inward.</p><figure><img loading="lazy" src="./assets/6b2590dc8e1111d8cd.png" alt="Example or diagram from the original study notes"></figure><p>Never</p><figure><img loading="lazy" src="./assets/a4157e9dbd7f15fb99.png" alt="Example or diagram from the original study notes"></figure><p>Benefits</p><p>✔ Testable</p><p>✔ Maintainable</p><p>✔ Framework independent</p><p>✔ Replace SQL Server with Cosmos DB easily</p><p>Interview answer</p><p>Clean Architecture separates business logic from infrastructure by organizing the application into layers. The Domain contains business rules, the Application contains use cases, Infrastructure implements external services like databases or messaging, and Presentation exposes the application. Dependencies always point toward the Domain, making the system easier to test, maintain, and evolve.</p>','One of the most common architecture questions.
Goal
Separate business logic from infrastructure so your application is:
easier to test
easier to maintain
independent of frameworks
independent of databases
independent of UI
Think of it as:
The inner layers never depend on the outer ones.
Typical Layers
Domain
Contains only business rules.
No EF Core.
No SQL.
No Azure.
No HTTP.
Application
Contains use cases.
Examples
Uses interfaces defined in Domain.
Infrastructure
Contains implementation.
Examples
Implements interfaces.
Presentation
API
MVC
Blazor
React Backend
Minimal APIs
Dependency Rule
Dependencies always point inward.
Never
Benefits
✔ Testable
✔ Maintainable
✔ Framework independent
✔ Replace SQL Server with Cosmos DB easily
Interview answer
Clean Architecture separates business logic from infrastructure by organizing the application into layers. The Domain contains business rules, the Application contains use cases, Infrastructure implements external services like databases or messaging, and Presentation exposes the application. Dependencies always point toward the Domain, making the system easier to test, maintain, and evolve.',7);
INSERT INTO lessons VALUES ('m12-l4','m12',2,'Onion Architecture','<p>Very similar to Clean Architecture.</p><p>Imagine an onion.</p><figure><img loading="lazy" src="./assets/eed7a26537ea608384.png" alt="Example or diagram from the original study notes"></figure><p>Everything depends on the center.</p><p>The Domain is at the center.</p><p>Differences from Clean Architecture</p><p>Clean Architecture defines explicit layer responsibilities.</p><p>Onion focuses on dependency direction.</p><p>In practice, many companies use both names interchangeably.</p>','Very similar to Clean Architecture.
Imagine an onion.
Everything depends on the center.
The Domain is at the center.
Differences from Clean Architecture
Clean Architecture defines explicit layer responsibilities.
Onion focuses on dependency direction.
In practice, many companies use both names interchangeably.',2);
INSERT INTO lessons VALUES ('m12-l5','m12',3,'Domain-Driven Design (DDD)','<p>Goal</p><p>Model software around business.</p><p>Instead of thinking</p><figure><img loading="lazy" src="./assets/c1519635f18f9a9b73.png" alt="Example or diagram from the original study notes"></figure><p>Think</p><figure><img loading="lazy" src="./assets/7ccc7990f555029a65.png" alt="Example or diagram from the original study notes"></figure><p>Building Blocks</p><p>Entity</p><p>Has identity.</p><figure><img loading="lazy" src="./assets/9fe9e7ede2a3158cb8.png" alt="Example or diagram from the original study notes"></figure><p>Value Object</p><p>No identity.</p><figure><img loading="lazy" src="./assets/b860665a436b9aacfc.png" alt="Example or diagram from the original study notes"></figure><p>Two equal values are the same.</p><p>Aggregate</p><p>Cluster of related entities.</p><figure><img loading="lazy" src="./assets/c4faf74940c76517a3.png" alt="Example or diagram from the original study notes"></figure><p>Only the Aggregate Root can be modified.</p><figure><img loading="lazy" src="./assets/66902f227804f20fbd.png" alt="Example or diagram from the original study notes"></figure><p>is the root.</p><p>Repository</p><p>Persistence abstraction.</p><figure><img loading="lazy" src="./assets/65319cfb641fe52ffc.png" alt="Example or diagram from the original study notes"></figure><p>instead of</p><figure><img loading="lazy" src="./assets/0ba0b992e32c9793b1.png" alt="Example or diagram from the original study notes"></figure><p>Domain Service</p><p>Business logic that doesn&#x27;t belong to one entity.</p><p>Example</p><figure><img loading="lazy" src="./assets/7e8485e033af816dbf.png" alt="Example or diagram from the original study notes"></figure><p>Interview example</p><p>Question:</p><p>&quot;What is an Aggregate?&quot;</p><p>Answer:</p><p>An Aggregate is a consistency boundary. All changes occur through the Aggregate Root, which ensures business rules remain valid.</p>','Goal
Model software around business.
Instead of thinking
Think
Building Blocks
Entity
Has identity.
Value Object
No identity.
Two equal values are the same.
Aggregate
Cluster of related entities.
Only the Aggregate Root can be modified.
is the root.
Repository
Persistence abstraction.
instead of
Domain Service
Business logic that doesn''t belong to one entity.
Example
Interview example
Question:
"What is an Aggregate?"
Answer:
An Aggregate is a consistency boundary. All changes occur through the Aggregate Root, which ensures business rules remain valid.',10);
INSERT INTO lessons VALUES ('m12-l6','m12',4,'Microservices','<p>Instead of</p><figure><img loading="lazy" src="./assets/310afe578e6fe827ce.png" alt="Example or diagram from the original study notes"></figure><p>Use</p><figure><img loading="lazy" src="./assets/4e69740ed55152c0c9.png" alt="Example or diagram from the original study notes"></figure><p>Each service owns:</p><p>its database</p><p>deployment</p><p>scaling</p><p>lifecycle</p><p>Advantages</p><p>Independent deployment</p><p>Independent scaling</p><p>Technology freedom</p><p>Fault isolation</p><p>Disadvantages</p><p>Distributed systems complexity</p><p>Messaging</p><p>Network failures</p><p>Monitoring</p><p>Consistency</p><p>Communication</p><p>REST</p><p>gRPC</p><p>RabbitMQ</p><p>Kafka</p><p>Azure Service Bus</p>','Instead of
Use
Each service owns:
its database
deployment
scaling
lifecycle
Advantages
Independent deployment
Independent scaling
Technology freedom
Fault isolation
Disadvantages
Distributed systems complexity
Messaging
Network failures
Monitoring
Consistency
Communication
REST
gRPC
RabbitMQ
Kafka
Azure Service Bus',2);
INSERT INTO lessons VALUES ('m12-l7','m12',5,'CQRS','<p>Command Query Responsibility Segregation</p><p>Separate</p><figure><img loading="lazy" src="./assets/44cc1777ef1e1d2698.png" alt="Example or diagram from the original study notes"></figure><p>from</p><figure><img loading="lazy" src="./assets/fc15d1c9d5ff7b5f53.png" alt="Example or diagram from the original study notes"></figure><p>Example</p><figure><img loading="lazy" src="./assets/7fafb6589288919704.png" alt="Example or diagram from the original study notes"></figure><p>writes.</p><figure><img loading="lazy" src="./assets/9e2753825ce8b66d46.png" alt="Example or diagram from the original study notes"></figure><p>reads.</p><p>Benefits</p><p>Optimized reads</p><p>Optimized writes</p><p>Independent scaling</p><p>Common Interview Question</p><p>&quot;Should every application use CQRS?&quot;</p><p>No.</p><p>Adds complexity.</p><p>Best for:</p><p>large systems</p><p>high traffic</p><p>event-driven architectures</p>','Command Query Responsibility Segregation
Separate
from
Example
writes.
reads.
Benefits
Optimized reads
Optimized writes
Independent scaling
Common Interview Question
"Should every application use CQRS?"
No.
Adds complexity.
Best for:
large systems
high traffic
event-driven architectures',4);
INSERT INTO lessons VALUES ('m12-l8','m12',6,'MediatR','<p>Popular .NET library implementing the Mediator pattern.</p><p>Instead of</p><figure><img loading="lazy" src="./assets/afea22a508fe1d634e.png" alt="Example or diagram from the original study notes"></figure><p>Controller sends</p><figure><img loading="lazy" src="./assets/cf2b77355fbf71f26e.png" alt="Example or diagram from the original study notes"></figure><p>Mediator finds</p><figure><img loading="lazy" src="./assets/e52133ca9be012462b.png" alt="Example or diagram from the original study notes"></figure><p>Advantages</p><p>Loose coupling</p><p>Single responsibility</p><p>Pipeline behaviors</p><p>Validation</p><p>Logging</p><p>Caching</p>','Popular .NET library implementing the Mediator pattern.
Instead of
Controller sends
Mediator finds
Advantages
Loose coupling
Single responsibility
Pipeline behaviors
Validation
Logging
Caching',3);
INSERT INTO lessons VALUES ('m12-l9','m12',7,'Docker','<p>Docker packages your application with everything it needs.</p><p>Without Docker</p><figure><img loading="lazy" src="./assets/546f2e412aa821a198.png" alt="Example or diagram from the original study notes"></figure><p>With Docker</p><figure><img loading="lazy" src="./assets/1ca02931378ed2fda2.png" alt="Example or diagram from the original study notes"></figure><p>Docker image</p><p>Blueprint</p><p>Docker container</p><p>Running instance</p><p>Typical Dockerfile</p><figure><img loading="lazy" src="./assets/b4e723ab4a20a9e70a.png" alt="Example or diagram from the original study notes"></figure><p>Benefits</p><p>Consistent deployments</p><p>Isolation</p><p>Fast startup</p><p>Portable</p>','Docker packages your application with everything it needs.
Without Docker
With Docker
Docker image
Blueprint
Docker container
Running instance
Typical Dockerfile
Benefits
Consistent deployments
Isolation
Fast startup
Portable',3);
INSERT INTO lessons VALUES ('m12-l10','m12',8,'Kubernetes','<p>Manages Docker containers.</p><p>Handles</p><p>Scaling</p><p>Self-healing</p><p>Rolling updates</p><p>Load balancing</p><p>Secrets</p><p>Configuration</p><p>Important concepts</p><p>Pod</p><p>Smallest deployable unit</p><p>Deployment</p><p>Desired number of Pods</p><p>Service</p><p>Stable endpoint</p><p>Ingress</p><p>External access</p><p>Interview</p><p>&quot;What happens if a Pod crashes?&quot;</p><p>Kubernetes automatically creates another Pod.</p>','Manages Docker containers.
Handles
Scaling
Self-healing
Rolling updates
Load balancing
Secrets
Configuration
Important concepts
Pod
Smallest deployable unit
Deployment
Desired number of Pods
Service
Stable endpoint
Ingress
External access
Interview
"What happens if a Pod crashes?"
Kubernetes automatically creates another Pod.',2);
INSERT INTO lessons VALUES ('m12-l11','m12',9,'GitFlow','<p>Branch strategy.</p><figure><img loading="lazy" src="./assets/1a26cab877ed5557d1.png" alt="Example or diagram from the original study notes"></figure><p>Workflow</p><p>Feature</p><p>↓</p><p>Develop</p><p>↓</p><p>Release</p><p>↓</p><p>Main</p><p>Benefits</p><p>Controlled releases</p><p>Parallel development</p>','Branch strategy.
Workflow
Feature
↓
Develop
↓
Release
↓
Main
Benefits
Controlled releases
Parallel development',2);
INSERT INTO lessons VALUES ('m12-l12','m12',10,'CI/CD','<p>Continuous Integration</p><p>Every commit</p><p>↓</p><p>Build</p><p>↓</p><p>Run tests</p><p>↓</p><p>Static analysis</p><p>↓</p><p>Package</p><p>Continuous Deployment</p><p>↓</p><p>Automatically deploy</p><p>Azure DevOps</p><p>GitHub Actions</p><p>Jenkins</p><p>GitLab CI</p><p>Pipeline</p><figure><img loading="lazy" src="./assets/460fd60d7cc2dee7de.png" alt="Example or diagram from the original study notes"></figure>','Continuous Integration
Every commit
↓
Build
↓
Run tests
↓
Static analysis
↓
Package
Continuous Deployment
↓
Automatically deploy
Azure DevOps
GitHub Actions
Jenkins
GitLab CI
Pipeline',2);
INSERT INTO lessons VALUES ('m12-l13','m12',11,'Unit Testing','<p>Tests one class in isolation.</p><p>Mock dependencies.</p><p>Example</p><figure><img loading="lazy" src="./assets/a43a4f69ebc4e1d241.png" alt="Example or diagram from the original study notes"></figure><p>without SQL Server.</p><p>Characteristics:</p><p>Fast</p><p>Deterministic</p><p>No external dependencies</p>','Tests one class in isolation.
Mock dependencies.
Example
without SQL Server.
Characteristics:
Fast
Deterministic
No external dependencies',2);
INSERT INTO lessons VALUES ('m12-l14','m12',12,'Integration Testing','<p>Tests multiple components working together.</p><p>Examples:</p><p>API + Database</p><p>API + Message Broker</p><p>EF Core + SQL Server</p><p>Often uses WebApplicationFactory in ASP.NET Core for end-to-end API testing.</p>','Tests multiple components working together.
Examples:
API + Database
API + Message Broker
EF Core + SQL Server
Often uses WebApplicationFactory in ASP.NET Core for end-to-end API testing.',2);
INSERT INTO lessons VALUES ('m12-l15','m12',13,'Test-Driven Development (TDD)','<p>Cycle:</p><figure><img loading="lazy" src="./assets/e0fac4ddb4d4de0d06.png" alt="Example or diagram from the original study notes"></figure><p>Write a failing test.</p><p>↓</p><figure><img loading="lazy" src="./assets/3b39a06bd63c7406a4.png" alt="Example or diagram from the original study notes"></figure><p>Write the minimum code to pass.</p><p>↓</p><figure><img loading="lazy" src="./assets/65d65569b039665deb.png" alt="Example or diagram from the original study notes"></figure><p>Improve the code while keeping tests green.</p><p>Benefits:</p><p>Better design</p><p>High confidence when refactoring</p><p>Living documentation</p><p>TDD is a design technique, not just a testing technique.</p>','Cycle:
Write a failing test.
↓
Write the minimum code to pass.
↓
Improve the code while keeping tests green.
Benefits:
Better design
High confidence when refactoring
Living documentation
TDD is a design technique, not just a testing technique.',3);
INSERT INTO lessons VALUES ('m12-l16','m12',14,'Mocking','<p>A mock replaces a real dependency during tests.</p><p>Example:</p><figure><img loading="lazy" src="./assets/08270cbb3dd11162b4.png" alt="Example or diagram from the original study notes"></figure><p>Common .NET libraries:</p><p>Moq</p><p>NSubstitute</p><p>FakeItEasy</p><p>Use mocks for databases, external APIs, email services, queues, and other external dependencies.</p>','A mock replaces a real dependency during tests.
Example:
Common .NET libraries:
Moq
NSubstitute
FakeItEasy
Use mocks for databases, external APIs, email services, queues, and other external dependencies.',2);
INSERT INTO lessons VALUES ('m12-l17','m12',15,'OAuth 2.0','<p>OAuth 2.0 is an authorization framework.</p><p>It answers:</p><p>&quot;Can this application access this resource on behalf of the user?&quot;</p><p>Actors:</p><p>Resource Owner (User)</p><p>Client (Application)</p><p>Authorization Server</p><p>Resource Server (API)</p><p>Common flows today:</p><p>Authorization Code + PKCE (web/mobile apps)</p><p>Client Credentials (service-to-service)</p><p>Device Code (devices without browsers)</p><p>OAuth does not define how the user&#x27;s identity is represented.</p>','OAuth 2.0 is an authorization framework.
It answers:
"Can this application access this resource on behalf of the user?"
Actors:
Resource Owner (User)
Client (Application)
Authorization Server
Resource Server (API)
Common flows today:
Authorization Code + PKCE (web/mobile apps)
Client Credentials (service-to-service)
Device Code (devices without browsers)
OAuth does not define how the user''s identity is represented.',2);
INSERT INTO lessons VALUES ('m12-l18','m12',16,'OpenID Connect (OIDC)','<p>OIDC adds authentication on top of OAuth 2.0.</p><p>It answers:</p><p>&quot;Who is the user?&quot;</p><p>It introduces the ID Token, which contains identity information such as the user&#x27;s subject, name, and email.</p><p>Common providers:</p><p>Microsoft Entra ID</p><p>Auth0</p><p>Okta</p><p>Google</p><p>A common interview question is the difference:</p><p>OAuth 2.0 → Authorization</p><p>OpenID Connect → Authentication + Identity</p>','OIDC adds authentication on top of OAuth 2.0.
It answers:
"Who is the user?"
It introduces the ID Token, which contains identity information such as the user''s subject, name, and email.
Common providers:
Microsoft Entra ID
Auth0
Okta
Google
A common interview question is the difference:
OAuth 2.0 → Authorization
OpenID Connect → Authentication + Identity',2);
INSERT INTO lessons VALUES ('m12-l19','m12',17,'JWT (JSON Web Token)','<p>A JWT is a compact token format commonly used with OAuth 2.0 and OIDC.</p><p>Structure:</p><figure><img loading="lazy" src="./assets/d3fe229c38f2e7561c.png" alt="Example or diagram from the original study notes"></figure><p>Typical claims:</p><p>sub (subject)</p><p>iss (issuer)</p><p>aud (audience)</p><p>exp (expiration)</p><p>roles or permissions</p><p>Best practices:</p><p>Always validate issuer, audience, signature, and expiration.</p><p>Use HTTPS.</p><p>Keep expiration reasonably short.</p><p>Avoid putting sensitive data in the payload because it is only Base64Url encoded, not encrypted.</p>','A JWT is a compact token format commonly used with OAuth 2.0 and OIDC.
Structure:
Typical claims:
sub (subject)
iss (issuer)
aud (audience)
exp (expiration)
roles or permissions
Best practices:
Always validate issuer, audience, signature, and expiration.
Use HTTPS.
Keep expiration reasonably short.
Avoid putting sensitive data in the payload because it is only Base64Url encoded, not encrypted.',2);
INSERT INTO lessons VALUES ('m12-l20','m12',18,'Redis','<p>Redis is an in-memory data store used for:</p><p>Distributed caching</p><p>Session storage</p><p>Distributed locks</p><p>Pub/Sub</p><p>Rate limiting</p><p>Benefits:</p><p>Extremely low latency</p><p>Reduces database load</p><p>Improves scalability</p><p>Common .NET usage:</p><figure><img loading="lazy" src="./assets/611e8bd0a7e011264b.png" alt="Example or diagram from the original study notes"></figure>','Redis is an in-memory data store used for:
Distributed caching
Session storage
Distributed locks
Pub/Sub
Rate limiting
Benefits:
Extremely low latency
Reduces database load
Improves scalability
Common .NET usage:',2);
INSERT INTO lessons VALUES ('m12-l21','m12',19,'Caching','<p>Caching stores frequently accessed data closer to the application.</p><p>Types:</p><p>In-Memory Cache</p><p>Fastest.</p><p>Only available within one application instance.</p><p>Distributed Cache</p><p>Redis</p><p>Shared across multiple servers.</p><p>Common strategies:</p><p>Cache Aside</p><p>Read Through</p><p>Write Through</p><p>Write Behind</p><p>Challenges:</p><p>Cache invalidation</p><p>Expiration policies</p><p>Consistency</p>','Caching stores frequently accessed data closer to the application.
Types:
In-Memory Cache
Fastest.
Only available within one application instance.
Distributed Cache
Redis
Shared across multiple servers.
Common strategies:
Cache Aside
Read Through
Write Through
Write Behind
Challenges:
Cache invalidation
Expiration policies
Consistency',2);
INSERT INTO lessons VALUES ('m12-l22','m12',20,'RabbitMQ, Kafka, and ActiveMQ','<p>All are message brokers, but they have different strengths.</p><div class="tablewrap"><table><tr><td>Broker</td><td>Best For</td></tr><tr><td>RabbitMQ</td><td>Reliable work queues, task processing, routing</td></tr><tr><td>Kafka</td><td>High-throughput event streaming, analytics, event sourcing</td></tr><tr><td>ActiveMQ</td><td>Enterprise messaging, JMS compatibility, legacy integration</td></tr></table></div><p>Common messaging concepts:</p><p>Producers</p><p>Consumers</p><p>Queues</p><p>Topics</p><p>Acknowledgments</p><p>Retry policies</p><p>Dead Letter Queues (DLQs)</p><p>Idempotent consumers</p>','All are message brokers, but they have different strengths.
Broker | Best For
RabbitMQ | Reliable work queues, task processing, routing
Kafka | High-throughput event streaming, analytics, event sourcing
ActiveMQ | Enterprise messaging, JMS compatibility, legacy integration
Common messaging concepts:
Producers
Consumers
Queues
Topics
Acknowledgments
Retry policies
Dead Letter Queues (DLQs)
Idempotent consumers',2);
INSERT INTO lessons VALUES ('m12-l23','m12',21,'Performance Optimization','<p>Common areas:</p><p>Avoid unnecessary database queries (N+1 problem)</p><p>Use indexes</p><p>Use AsNoTracking() for read-only EF Core queries</p><p>Project only required columns (Select)</p><p>Use pagination</p><p>Batch operations (ExecuteUpdate, bulk operations)</p><p>Use caching</p><p>Optimize algorithms and data structures</p><p>Measure before optimizing</p><p>Always profile first—don&#x27;t optimize based on assumptions.</p>','Common areas:
Avoid unnecessary database queries (N+1 problem)
Use indexes
Use AsNoTracking() for read-only EF Core queries
Project only required columns (Select)
Use pagination
Batch operations (ExecuteUpdate, bulk operations)
Use caching
Optimize algorithms and data structures
Measure before optimizing
Always profile first—don''t optimize based on assumptions.',2);
INSERT INTO lessons VALUES ('m12-l24','m12',22,'Memory Management','<p>.NET uses a managed heap and a Garbage Collector (GC).</p><p>Heap generations:</p><p>Generation 0 (short-lived objects)</p><p>Generation 1</p><p>Generation 2 (long-lived objects)</p><p>Large objects (typically over 85 KB) are allocated on the Large Object Heap (LOH).</p><p>Common memory issues:</p><p>Memory leaks caused by event subscriptions or static references</p><p>Excessive allocations</p><p>Large temporary objects</p><p>Frequent boxing/unboxing</p><p>Best practices:</p><p>Dispose unmanaged resources (IDisposable)</p><p>Use await using for async disposable resources</p><p>Minimize allocations in hot paths</p><p>Consider object pooling for expensive reusable objects</p>','.NET uses a managed heap and a Garbage Collector (GC).
Heap generations:
Generation 0 (short-lived objects)
Generation 1
Generation 2 (long-lived objects)
Large objects (typically over 85 KB) are allocated on the Large Object Heap (LOH).
Common memory issues:
Memory leaks caused by event subscriptions or static references
Excessive allocations
Large temporary objects
Frequent boxing/unboxing
Best practices:
Dispose unmanaged resources (IDisposable)
Use await using for async disposable resources
Minimize allocations in hot paths
Consider object pooling for expensive reusable objects',2);
INSERT INTO lessons VALUES ('m12-l25','m12',23,'Parallel Programming','<p>Used to improve throughput for CPU-bound work.</p><p>Common APIs:</p><p>Task</p><p>async/await (primarily for I/O-bound operations)</p><p>Parallel.ForEach</p><p>Task.WhenAll</p><p>Parallel.ForEachAsync</p><p>Key distinction:</p><p>Concurrency = multiple tasks progressing independently.</p><p>Parallelism = multiple tasks executing simultaneously.</p><p>Be aware of:</p><p>Race conditions</p><p>Deadlocks</p><p>Thread safety</p><p>Lock contention</p>','Used to improve throughput for CPU-bound work.
Common APIs:
Task
async/await (primarily for I/O-bound operations)
Parallel.ForEach
Task.WhenAll
Parallel.ForEachAsync
Key distinction:
Concurrency = multiple tasks progressing independently.
Parallelism = multiple tasks executing simultaneously.
Be aware of:
Race conditions
Deadlocks
Thread safety
Lock contention',2);
INSERT INTO lessons VALUES ('m12-l26','m12',24,'Logging and Observability','<p>Logging tells you what happened.</p><p>Observability helps you understand why it happened.</p><p>Three pillars:</p><p>Logs</p><p>Use structured logging.</p><figure><img loading="lazy" src="./assets/82c567378376741725.png" alt="Example or diagram from the original study notes"></figure><p>Avoid string interpolation because structured properties become searchable.</p><p>Metrics</p><p>Examples:</p><p>Request count</p><p>Error rate</p><p>Response time</p><p>CPU</p><p>Memory</p><p>Traces</p><p>Distributed tracing follows a request across multiple microservices.</p><p>OpenTelemetry is the emerging standard for collecting logs, metrics, and traces, and exporting them to platforms such as Azure Monitor, Grafana, Jaeger, or Datadog.</p>','Logging tells you what happened.
Observability helps you understand why it happened.
Three pillars:
Logs
Use structured logging.
Avoid string interpolation because structured properties become searchable.
Metrics
Examples:
Request count
Error rate
Response time
CPU
Memory
Traces
Distributed tracing follows a request across multiple microservices.
OpenTelemetry is the emerging standard for collecting logs, metrics, and traces, and exporting them to platforms such as Azure Monitor, Grafana, Jaeger, or Datadog.',2);
INSERT INTO lessons VALUES ('m12-l27','m12',25,'Security Best Practices (OWASP Top 10)','<p>Every lead developer should understand the major risks.</p><p>Key categories include:</p><p>Broken Access Control: Enforce authorization on every protected resource.</p><p>Cryptographic Failures: Encrypt sensitive data, use modern algorithms, and never store plaintext passwords.</p><p>Injection: Use parameterized SQL queries and ORM features to prevent SQL injection.</p><p>Insecure Design: Apply secure design principles early rather than relying only on implementation fixes.</p><p>Security Misconfiguration: Disable unnecessary features, secure headers, and keep software patched.</p><p>Vulnerable Components: Regularly update dependencies and monitor for known CVEs.</p><p>Authentication Failures: Use MFA where appropriate, strong password policies, and secure session management.</p><p>Software and Data Integrity Failures: Validate software supply chains and signed packages.</p><p>Logging and Monitoring Failures: Log security events and monitor for suspicious behavior.</p><p>Server-Side Request Forgery (SSRF): Validate outbound requests and restrict network access.</p><p>For ASP.NET Core APIs, practical security measures include:</p><p>Enforce HTTPS.</p><p>Validate JWTs correctly.</p><p>Store secrets in a secure vault (such as Azure Key Vault).</p><p>Use least-privilege access.</p><p>Implement rate limiting.</p><p>Validate all input.</p><p>Avoid exposing internal exception details.</p><p>Keep dependencies updated.</p><p>Perform security scanning in your CI/CD pipeline.</p><p>What interviewers expect from a Lead Developer</p><p>Beyond defining these concepts, they typically expect you to explain:</p><p>When you would use each pattern or technology.</p><p>Why you chose it over alternatives.</p><p>What trade-offs it introduces.</p><p>How you&#x27;ve implemented it in production.</p><p>What problems you encountered and how you solved them.</p><p>Being able to relate each topic to real production experience is often what distinguishes a lead-level candidate from a senior developer.</p>','Every lead developer should understand the major risks.
Key categories include:
Broken Access Control: Enforce authorization on every protected resource.
Cryptographic Failures: Encrypt sensitive data, use modern algorithms, and never store plaintext passwords.
Injection: Use parameterized SQL queries and ORM features to prevent SQL injection.
Insecure Design: Apply secure design principles early rather than relying only on implementation fixes.
Security Misconfiguration: Disable unnecessary features, secure headers, and keep software patched.
Vulnerable Components: Regularly update dependencies and monitor for known CVEs.
Authentication Failures: Use MFA where appropriate, strong password policies, and secure session management.
Software and Data Integrity Failures: Validate software supply chains and signed packages.
Logging and Monitoring Failures: Log security events and monitor for suspicious behavior.
Server-Side Request Forgery (SSRF): Validate outbound requests and restrict network access.
For ASP.NET Core APIs, practical security measures include:
Enforce HTTPS.
Validate JWTs correctly.
Store secrets in a secure vault (such as Azure Key Vault).
Use least-privilege access.
Implement rate limiting.
Validate all input.
Avoid exposing internal exception details.
Keep dependencies updated.
Perform security scanning in your CI/CD pipeline.
What interviewers expect from a Lead Developer
Beyond defining these concepts, they typically expect you to explain:
When you would use each pattern or technology.
Why you chose it over alternatives.
What trade-offs it introduces.
How you''ve implemented it in production.
What problems you encountered and how you solved them.
Being able to relate each topic to real production experience is often what distinguishes a lead-level candidate from a senior developer.',2);
INSERT INTO modules VALUES ('m13',12,'Interview Roadmap','A broad guide to the senior developer interview','compass','General(1).docx');
INSERT INTO lessons VALUES ('m13-l1','m13',0,'Overview','<p>For a .NET Lead Developer interview, you should expect the interview to focus less on algorithms alone and more on technical leadership, system design, modern .NET development, cloud architecture, and mentoring. Their engineering interviews typically evaluate whether you can design scalable enterprise systems, write clean code, and lead a team.</p><p>Here&#x27;s what is most commonly asked.</p>','For a .NET Lead Developer interview, you should expect the interview to focus less on algorithms alone and more on technical leadership, system design, modern .NET development, cloud architecture, and mentoring. Their engineering interviews typically evaluate whether you can design scalable enterprise systems, write clean code, and lead a team.
Here''s what is most commonly asked.',2);
INSERT INTO lessons VALUES ('m13-l2','m13',1,'C# and .NET (Very High Probability)','<p>Expect questions like:</p><p>What are the differences between record, class, and struct?</p><p>Explain delegates, events, and expression trees.</p><p>What is covariance and contravariance?</p><p>Explain async/await internally.</p><p>When should you use ValueTask instead of Task?</p><p>Explain IEnumerable, IQueryable, and IAsyncEnumerable.</p><p>How does the .NET garbage collector work?</p><p>Explain memory leaks in managed code.</p><p>What happens when you forget to dispose an object?</p><p>What is Span&lt;T&gt;?</p><p>Explain boxing and unboxing.</p><p>How does dependency injection work internally?</p><p>Explain middleware execution order.</p><p>Difference between Minimal APIs and Controllers.</p><p>Example:</p><figure><img loading="lazy" src="./assets/e3fd5e24549b334e2c.png" alt="Example or diagram from the original study notes"></figure><p>Question:</p><p>What happens to this exception?</p>','Expect questions like:
What are the differences between record, class, and struct?
Explain delegates, events, and expression trees.
What is covariance and contravariance?
Explain async/await internally.
When should you use ValueTask instead of Task?
Explain IEnumerable, IQueryable, and IAsyncEnumerable.
How does the .NET garbage collector work?
Explain memory leaks in managed code.
What happens when you forget to dispose an object?
What is Span<T>?
Explain boxing and unboxing.
How does dependency injection work internally?
Explain middleware execution order.
Difference between Minimal APIs and Controllers.
Example:
Question:
What happens to this exception?',2);
INSERT INTO lessons VALUES ('m13-l3','m13',2,'ASP.NET Core','<p>Expect questions about</p><p>Middleware pipeline</p><p>Authentication vs Authorization</p><p>JWT</p><p>OAuth2</p><p>OpenID Connect</p><p>Policy-based authorization</p><p>Rate limiting</p><p>Global exception handling</p><p>Logging</p><p>Configuration</p><p>Health checks</p><p>API Versioning</p><p>Example:</p><p>Design a secure REST API used by millions of users.</p>','Expect questions about
Middleware pipeline
Authentication vs Authorization
JWT
OAuth2
OpenID Connect
Policy-based authorization
Rate limiting
Global exception handling
Logging
Configuration
Health checks
API Versioning
Example:
Design a secure REST API used by millions of users.',2);
INSERT INTO lessons VALUES ('m13-l4','m13',3,'Entity Framework Core','<p>Very common.</p><p>Questions include</p><p>Tracking vs NoTracking</p><p>Lazy loading</p><p>Split queries</p><p>Compiled queries</p><p>ExecuteUpdate</p><p>Bulk updates</p><p>Transactions</p><p>Optimistic concurrency</p><p>Migration strategy</p><p>Repository pattern</p><p>Example:</p><p>Why is this slow?</p><figure><img loading="lazy" src="./assets/a84330926688322ec2.png" alt="Example or diagram from the original study notes"></figure><p>How would you improve it?</p>','Very common.
Questions include
Tracking vs NoTracking
Lazy loading
Split queries
Compiled queries
ExecuteUpdate
Bulk updates
Transactions
Optimistic concurrency
Migration strategy
Repository pattern
Example:
Why is this slow?
How would you improve it?',2);
INSERT INTO lessons VALUES ('m13-l5','m13',4,'SQL (Very Common)','<p>Expect:</p><p>Indexes</p><p>Clustered vs Nonclustered</p><p>Deadlocks</p><p>Isolation Levels</p><p>Execution Plans</p><p>CTEs</p><p>Window Functions</p><p>MERGE</p><p>Stored Procedures</p><p>Coding example:</p><p>Find the second highest salary.</p><p>D</p><figure><img loading="lazy" src="./assets/9e12c8a6b0ede6776c.png" alt="Example or diagram from the original study notes"></figure>','Expect:
Indexes
Clustered vs Nonclustered
Deadlocks
Isolation Levels
Execution Plans
CTEs
Window Functions
MERGE
Stored Procedures
Coding example:
Find the second highest salary.
D',2);
INSERT INTO lessons VALUES ('m13-l6','m13',5,'LINQ Coding','<p>Very common.</p><p>Example:</p><figure><img loading="lazy" src="./assets/5c077d9270d42b335a.png" alt="Example or diagram from the original study notes"></figure><p>Find</p><p>duplicate emails</p><p>highest salary by department</p><p>top 5 customers</p><p>remove duplicates</p><p>group by month</p>','Very common.
Example:
Find
duplicate emails
highest salary by department
top 5 customers
remove duplicates
group by month',2);
INSERT INTO lessons VALUES ('m13-l7','m13',6,'System Design (Most Important)','<p>Since this is a Lead role, expect at least one architecture interview.</p><p>Examples:</p><p>Design</p><p>Banking API</p><p>Credit report platform</p><p>Fraud detection service</p><p>Notification system</p><p>Order Processing</p><p>Document Management</p><p>You&#x27;ll need to discuss</p><p>API Gateway</p><p>Microservices</p><p>Messaging</p><p>Caching</p><p>Retry</p><p>Circuit Breaker</p><p>Distributed Transactions</p><p>Event-driven architecture</p><p>Eventual Consistency</p>','Since this is a Lead role, expect at least one architecture interview.
Examples:
Design
Banking API
Credit report platform
Fraud detection service
Notification system
Order Processing
Document Management
You''ll need to discuss
API Gateway
Microservices
Messaging
Caching
Retry
Circuit Breaker
Distributed Transactions
Event-driven architecture
Eventual Consistency',2);
INSERT INTO lessons VALUES ('m13-l8','m13',7,'Azure','<p>Very common.</p><p>Questions</p><p>Azure App Service</p><p>Azure Functions</p><p>Service Bus</p><p>Event Grid</p><p>Key Vault</p><p>Storage</p><p>Azure SQL</p><p>Cosmos DB</p><p>AKS</p><p>Application Insights</p>','Very common.
Questions
Azure App Service
Azure Functions
Service Bus
Event Grid
Key Vault
Storage
Azure SQL
Cosmos DB
AKS
Application Insights',2);
INSERT INTO lessons VALUES ('m13-l9','m13',8,'Distributed Systems','<p>Frequently asked.</p><p>Explain</p><p>Idempotency</p><p>Retry</p><p>Exponential Backoff</p><p>Message Ordering</p><p>Dead Letter Queue</p><p>Outbox Pattern</p><p>Saga Pattern</p><p>CQRS</p><p>Event Sourcing</p>','Frequently asked.
Explain
Idempotency
Retry
Exponential Backoff
Message Ordering
Dead Letter Queue
Outbox Pattern
Saga Pattern
CQRS
Event Sourcing',2);
INSERT INTO lessons VALUES ('m13-l10','m13',9,'Design Patterns','<p>Know</p><p>Factory</p><p>Strategy</p><p>Decorator</p><p>Mediator</p><p>CQRS</p><p>Repository</p><p>Unit of Work</p><p>Dependency Injection</p><p>Adapter</p>','Know
Factory
Strategy
Decorator
Mediator
CQRS
Repository
Unit of Work
Dependency Injection
Adapter',2);
INSERT INTO lessons VALUES ('m13-l11','m13',10,'SOLID','<p>Almost guaranteed.</p><p>Expect</p><p>&quot;What SOLID principle is violated here?&quot;</p>','Almost guaranteed.
Expect
"What SOLID principle is violated here?"',2);
INSERT INTO lessons VALUES ('m13-l12','m13',11,'Leadership Questions','<p>This is where many candidates lose points.</p><p>Examples:</p><p>How do you</p><p>mentor junior developers?</p><p>perform code reviews?</p><p>resolve conflicts?</p><p>estimate work?</p><p>deal with technical debt?</p><p>convince management to refactor?</p><p>balance deadlines vs quality?</p><p>improve team productivity?</p><p>coach poor performers?</p><p>introduce new technologies?</p>','This is where many candidates lose points.
Examples:
How do you
mentor junior developers?
perform code reviews?
resolve conflicts?
estimate work?
deal with technical debt?
convince management to refactor?
balance deadlines vs quality?
improve team productivity?
coach poor performers?
introduce new technologies?',2);
INSERT INTO lessons VALUES ('m13-l13','m13',12,'Behavioral Questions','<p>Examples</p><p>Tell me about</p><p>a production outage</p><p>your biggest mistake</p><p>disagreement with an architect</p><p>leading a migration</p><p>influencing stakeholders</p><p>delivering under pressure</p><p>handling impossible deadlines</p><p>Use the STAR (Situation, Task, Action, Result) format.</p>','Examples
Tell me about
a production outage
your biggest mistake
disagreement with an architect
leading a migration
influencing stakeholders
delivering under pressure
handling impossible deadlines
Use the STAR (Situation, Task, Action, Result) format.',2);
INSERT INTO lessons VALUES ('m13-l14','m13',13,'Coding Questions','<p>These are typical coding exercises for a Lead .NET position.</p><p>1. LRU Cache</p><p>Implement</p><figure><img loading="lazy" src="./assets/dc27eafed1c13cd000.png" alt="Example or diagram from the original study notes"></figure><p>Complexity</p><figure><img loading="lazy" src="./assets/a49001d1a3417ea0c7.png" alt="Example or diagram from the original study notes"></figure><p>2. Merge Intervals</p><figure><img loading="lazy" src="./assets/ac7290810b06afe87b.png" alt="Example or diagram from the original study notes"></figure><p>Output</p><figure><img loading="lazy" src="./assets/7016b53b65495f91f7.png" alt="Example or diagram from the original study notes"></figure><p>3. Producer Consumer</p><p>Implement using</p><figure><img loading="lazy" src="./assets/af42db237039c713d7.png" alt="Example or diagram from the original study notes"></figure><p>or</p><figure><img loading="lazy" src="./assets/d7da8484e2a6d57583.png" alt="Example or diagram from the original study notes"></figure><p>4. API Rate Limiter</p><p>Implement</p><figure><img loading="lazy" src="./assets/2786cd86ab793cb757.png" alt="Example or diagram from the original study notes"></figure><p>5. Tree Traversal</p><p>DFS</p><p>BFS</p><p>Recursive</p><p>Iterative</p><p>6. Thread-safe Singleton</p><p>Implement correctly.</p><p>7. Dependency Injection</p><p>Implement your own mini DI container.</p><p>8. LINQ Challenge</p><p>Given</p><figure><img loading="lazy" src="./assets/7d37ebd4d66720db3d.png" alt="Example or diagram from the original study notes"></figure><p>Find</p><figure><img loading="lazy" src="./assets/df0f2ca2c42c238247.png" alt="Example or diagram from the original study notes"></figure><p>9. Async Programming</p><p>Identify what&#x27;s wrong.</p><figure><img loading="lazy" src="./assets/5bd78b02f5136e549c.png" alt="Example or diagram from the original study notes"></figure><p>10. Refactoring Exercise</p><p>They give ugly code like</p><figure><img loading="lazy" src="./assets/917bdedfd915e2a6b7.png" alt="Example or diagram from the original study notes"></figure><p>Improve readability while preserving behavior.</p><p>Topics You Should Be Comfortable Explaining</p><p>Clean Architecture</p><p>Onion Architecture</p><p>DDD (Domain-Driven Design)</p><p>Microservices</p><p>CQRS</p><p>MediatR</p><p>Docker</p><p>Kubernetes</p><p>GitFlow</p><p>CI/CD</p><p>Unit Testing</p><p>Integration Testing</p><p>Test-Driven Development (TDD)</p><p>Mocking</p><p>OAuth2</p><p>OpenID Connect</p><p>JWT</p><p>Redis</p><p>Caching</p><p>RabbitMQ, Kafka, or ActiveMQ</p><p>Performance optimization</p><p>Memory management</p><p>Parallel programming</p><p>Logging and observability (OpenTelemetry, structured logging)</p><p>Security best practices (OWASP Top 10)</p><p>10 live coding exercises with solutions in C#,</p><p>and a 90-minute interview simulation that closely matches what senior U.S. companies typically use for Lead .NET Developer positions.</p><p>Since you&#x27;re interviewing for a .NET Lead Developer position, I&#x27;ll explain these topics at the level expected from someone with 10+ years of experience. The goal isn&#x27;t just to know what they are, but why they exist, how they&#x27;re implemented internally, and their performance implications. This is Part 1 (topics 1–5). The remaining topics are substantial enough that I&#x27;ll cover them in a follow-up.</p><p>This is one of the most common .NET interview questions, especially for Senior and Lead Developer positions. Understanding the stack and the managed heap is fundamental to understanding memory management, garbage collection, and performance.</p>','These are typical coding exercises for a Lead .NET position.
1. LRU Cache
Implement
Complexity
2. Merge Intervals
Output
3. Producer Consumer
Implement using
or
4. API Rate Limiter
Implement
5. Tree Traversal
DFS
BFS
Recursive
Iterative
6. Thread-safe Singleton
Implement correctly.
7. Dependency Injection
Implement your own mini DI container.
8. LINQ Challenge
Given
Find
9. Async Programming
Identify what''s wrong.
10. Refactoring Exercise
They give ugly code like
Improve readability while preserving behavior.
Topics You Should Be Comfortable Explaining
Clean Architecture
Onion Architecture
DDD (Domain-Driven Design)
Microservices
CQRS
MediatR
Docker
Kubernetes
GitFlow
CI/CD
Unit Testing
Integration Testing
Test-Driven Development (TDD)
Mocking
OAuth2
OpenID Connect
JWT
Redis
Caching
RabbitMQ, Kafka, or ActiveMQ
Performance optimization
Memory management
Parallel programming
Logging and observability (OpenTelemetry, structured logging)
Security best practices (OWASP Top 10)
10 live coding exercises with solutions in C#,
and a 90-minute interview simulation that closely matches what senior U.S. companies typically use for Lead .NET Developer positions.
Since you''re interviewing for a .NET Lead Developer position, I''ll explain these topics at the level expected from someone with 10+ years of experience. The goal isn''t just to know what they are, but why they exist, how they''re implemented internally, and their performance implications. This is Part 1 (topics 1–5). The remaining topics are substantial enough that I''ll cover them in a follow-up.
This is one of the most common .NET interview questions, especially for Senior and Lead Developer positions. Understanding the stack and the managed heap is fundamental to understanding memory management, garbage collection, and performance.',13);
INSERT INTO lessons VALUES ('m13-l15','m13',14,'What are the Stack and the Managed Heap?','<p>When your .NET application runs, the CLR (Common Language Runtime) manages memory using two primary areas:</p><p>Stack – stores execution-related data.</p><p>Managed Heap – stores objects created with new (reference types and boxed value types).</p><p>Think of them like this:</p><figure><img loading="lazy" src="./assets/c40d7c769d131680cc.png" alt="Example or diagram from the original study notes"></figure><p>The Stack</p><p>The stack is a region of memory used to manage method execution.</p><p>Each method call creates a stack frame.</p><p>Example:</p><figure><img loading="lazy" src="./assets/437a045ffda3e3be4e.png" alt="Example or diagram from the original study notes"></figure><p>When Main() starts:</p><figure><img loading="lazy" src="./assets/8977dc3142888bfc7c.png" alt="Example or diagram from the original study notes"></figure><p>When PrintAge() is called:</p><figure><img loading="lazy" src="./assets/e65643be81115962f5.png" alt="Example or diagram from the original study notes"></figure><p>When PrintAge() finishes, its stack frame is simply removed.</p><figure><img loading="lazy" src="./assets/0f42f48c25379c61cd.png" alt="Example or diagram from the original study notes"></figure><p>No garbage collection is required.</p><p>Characteristics of the Stack</p><p>Very fast allocation and deallocation.</p><p>Memory is automatically reclaimed when a method returns.</p><p>Stores:</p><p>Method parameters</p><p>Local variables</p><p>Value types (unless they&#x27;re fields of reference types)</p><p>References to heap objects</p><p>The stack follows a Last In, First Out (LIFO) structure.</p><p>Imagine stacking plates:</p><figure><img loading="lazy" src="./assets/cca52f561d1b674e66.png" alt="Example or diagram from the original study notes"></figure><p>The Managed Heap</p><p>The managed heap stores objects whose lifetime isn&#x27;t tied to a single method call.</p><p>Example:</p><figure><img loading="lazy" src="./assets/2ff339db345536a2c6.png" alt="Example or diagram from the original study notes"></figure><p>Memory looks like:</p><figure><img loading="lazy" src="./assets/54b3deb0bd3acfc32d.png" alt="Example or diagram from the original study notes"></figure><p>The variable customer is on the stack.</p><p>The actual object is on the managed heap.</p><p>Creating Multiple Objects</p><figure><img loading="lazy" src="./assets/a94df8dfdcc18bd11d.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/55b32d5e7b5c88f53e.png" alt="Example or diagram from the original study notes"></figure><p>Why Not Store Everything on the Stack?</p><p>Consider:</p><figure><img loading="lazy" src="./assets/dbb6d591af436fff8a.png" alt="Example or diagram from the original study notes"></figure><p>Suppose you pass it to another method.</p><figure><img loading="lazy" src="./assets/0ff88f77eb3488eb7a.png" alt="Example or diagram from the original study notes"></figure><p>If the object were stored on the stack, it would disappear when the creating method ended.</p><p>But other parts of the program might still need it.</p><p>Objects therefore live on the heap, where their lifetime is managed independently.</p><p>Value Types vs Reference Types</p><p>Value Types</p><figure><img loading="lazy" src="./assets/e6a0b81e324189fdb4.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/c4763c268cea479304.png" alt="Example or diagram from the original study notes"></figure><p>The value is stored directly.</p><p>Reference Types</p><figure><img loading="lazy" src="./assets/fa85a40b3f71f20dd9.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/caa2ca31742f0a14d4.png" alt="Example or diagram from the original study notes"></figure><p>What Happens During a Method Call?</p><p>Example:</p><figure><img loading="lazy" src="./assets/9c467843e563e7ba94.png" alt="Example or diagram from the original study notes"></figure><p>Before calling Print():</p><figure><img loading="lazy" src="./assets/3e5e79ddfdb03ae90e.png" alt="Example or diagram from the original study notes"></figure><p>Inside Print():</p><figure><img loading="lazy" src="./assets/0464a1df4e05ba301c.png" alt="Example or diagram from the original study notes"></figure><p>Both references point to the same object.</p><p>What Happens When the Method Ends?</p><p>When Run() finishes:</p><figure><img loading="lazy" src="./assets/b0c6d4ffdf8ef18bf3.png" alt="Example or diagram from the original study notes"></figure><p>The stack frame disappears immediately.</p><p>But what about the object?</p><figure><img loading="lazy" src="./assets/7ef88f531ec2b26051.png" alt="Example or diagram from the original study notes"></figure><p>Now no references point to it.</p><p>It&#x27;s called unreachable.</p><p>The Garbage Collector eventually removes it.</p><p>The Garbage Collector and the Heap</p><p>The GC periodically checks:</p><p>&quot;Can anything still reach this object?&quot;</p><p>If not:</p><figure><img loading="lazy" src="./assets/322eca58a3c2c69feb.png" alt="Example or diagram from the original study notes"></figure><p>This is why it&#x27;s called the managed heap—the CLR automatically manages object memory.</p><p>Stack vs Heap Performance</p><p>Allocating on the stack:</p><figure><img loading="lazy" src="./assets/2161cb493b606e0a24.png" alt="Example or diagram from the original study notes"></figure><p>Essentially just moves the stack pointer.</p><p>Very fast.</p><p>Allocating on the heap:</p><figure><img loading="lazy" src="./assets/79b818ab9d2234c35d.png" alt="Example or diagram from the original study notes"></figure><p>The CLR:</p><p>Finds available memory.</p><p>Creates the object.</p><p>Initializes its fields.</p><p>Returns a reference.</p><p>Eventually the GC must reclaim it.</p><p>Heap allocation is still very efficient in .NET, but it has more overhead than allocating a simple value on the stack.</p><p>Large Objects</p><p>Objects larger than about 85 KB are placed on the Large Object Heap (LOH).</p><p>Example:</p><figure><img loading="lazy" src="./assets/1ac4e4cb3bea7ee707.png" alt="Example or diagram from the original study notes"></figure><figure><img loading="lazy" src="./assets/9940c56354e02e5e5d.png" alt="Example or diagram from the original study notes"></figure><p>Large objects are treated differently because moving them during garbage collection can be expensive.</p><p>Common Interview Questions</p><p>Where are strings stored?</p><figure><img loading="lazy" src="./assets/30e74ca16fd663e26e.png" alt="Example or diagram from the original study notes"></figure><p>The name reference is stored on the stack (if it&#x27;s a local variable), while the string object is stored on the managed heap. String literals are also interned by default, so identical literals can share the same heap object.</p><p>Where is a struct stored?</p><p>It depends.</p><p>Local variable:</p><figure><img loading="lazy" src="./assets/2be23bfd5b36f40895.png" alt="Example or diagram from the original study notes"></figure><p>Usually on the stack.</p><p>Inside a class:</p><figure><img loading="lazy" src="./assets/319564c99c761b09ca.png" alt="Example or diagram from the original study notes"></figure><p>The Point is stored inline as part of the Customer object on the heap.</p><p>So the correct answer is:</p><p>Value types are stored wherever their containing object is stored.</p><p>Is everything on the stack automatically faster?</p><p>Not always.</p><p>Large structs can be slower because copying them is expensive.</p><p>Example:</p><figure><img loading="lazy" src="./assets/1f47985baed4b2c08d.png" alt="Example or diagram from the original study notes"></figure><p>Every assignment copies all the fields.</p><p>Lead Developer Interview Answer</p><p>If an interviewer asks, &quot;Explain the managed heap and the stack,&quot; a strong answer would be:</p><p>&quot;The stack stores execution-related data such as method frames, parameters, local variables, and references. It&#x27;s a LIFO structure, so allocation and deallocation are extremely fast because memory is reclaimed automatically when methods return. The managed heap stores objects whose lifetime isn&#x27;t tied to a single method call, such as instances of classes, arrays, and strings. The CLR manages the heap through the Garbage Collector, which periodically identifies unreachable objects and reclaims their memory. In practice, local value types are typically stored on the stack, while local reference variables store only references on the stack, with the actual objects residing on the managed heap. A value type that&#x27;s a field of a reference type is stored inline within that object on the heap.&quot;</p>','When your .NET application runs, the CLR (Common Language Runtime) manages memory using two primary areas:
Stack – stores execution-related data.
Managed Heap – stores objects created with new (reference types and boxed value types).
Think of them like this:
The Stack
The stack is a region of memory used to manage method execution.
Each method call creates a stack frame.
Example:
When Main() starts:
When PrintAge() is called:
When PrintAge() finishes, its stack frame is simply removed.
No garbage collection is required.
Characteristics of the Stack
Very fast allocation and deallocation.
Memory is automatically reclaimed when a method returns.
Stores:
Method parameters
Local variables
Value types (unless they''re fields of reference types)
References to heap objects
The stack follows a Last In, First Out (LIFO) structure.
Imagine stacking plates:
The Managed Heap
The managed heap stores objects whose lifetime isn''t tied to a single method call.
Example:
Memory looks like:
The variable customer is on the stack.
The actual object is on the managed heap.
Creating Multiple Objects
Why Not Store Everything on the Stack?
Consider:
Suppose you pass it to another method.
If the object were stored on the stack, it would disappear when the creating method ended.
But other parts of the program might still need it.
Objects therefore live on the heap, where their lifetime is managed independently.
Value Types vs Reference Types
Value Types
The value is stored directly.
Reference Types
What Happens During a Method Call?
Example:
Before calling Print():
Inside Print():
Both references point to the same object.
What Happens When the Method Ends?
When Run() finishes:
The stack frame disappears immediately.
But what about the object?
Now no references point to it.
It''s called unreachable.
The Garbage Collector eventually removes it.
The Garbage Collector and the Heap
The GC periodically checks:
"Can anything still reach this object?"
If not:
This is why it''s called the managed heap—the CLR automatically manages object memory.
Stack vs Heap Performance
Allocating on the stack:
Essentially just moves the stack pointer.
Very fast.
Allocating on the heap:
The CLR:
Finds available memory.
Creates the object.
Initializes its fields.
Returns a reference.
Eventually the GC must reclaim it.
Heap allocation is still very efficient in .NET, but it has more overhead than allocating a simple value on the stack.
Large Objects
Objects larger than about 85 KB are placed on the Large Object Heap (LOH).
Example:
Large objects are treated differently because moving them during garbage collection can be expensive.
Common Interview Questions
Where are strings stored?
The name reference is stored on the stack (if it''s a local variable), while the string object is stored on the managed heap. String literals are also interned by default, so identical literals can share the same heap object.
Where is a struct stored?
It depends.
Local variable:
Usually on the stack.
Inside a class:
The Point is stored inline as part of the Customer object on the heap.
So the correct answer is:
Value types are stored wherever their containing object is stored.
Is everything on the stack automatically faster?
Not always.
Large structs can be slower because copying them is expensive.
Example:
Every assignment copies all the fields.
Lead Developer Interview Answer
If an interviewer asks, "Explain the managed heap and the stack," a strong answer would be:
"The stack stores execution-related data such as method frames, parameters, local variables, and references. It''s a LIFO structure, so allocation and deallocation are extremely fast because memory is reclaimed automatically when methods return. The managed heap stores objects whose lifetime isn''t tied to a single method call, such as instances of classes, arrays, and strings. The CLR manages the heap through the Garbage Collector, which periodically identifies unreachable objects and reclaims their memory. In practice, local value types are typically stored on the stack, while local reference variables store only references on the stack, with the actual objects residing on the managed heap. A value type that''s a field of a reference type is stored inline within that object on the heap."',34);
INSERT INTO questions VALUES (1,'m1','Which type has value-based equality by default and supports nondestructive mutation with with expressions?','record','Records synthesize value-based equality and support with expressions; record classes remain reference types.');
INSERT INTO wrong_answers VALUES (1,0,'class');
INSERT INTO wrong_answers VALUES (1,1,'interface');
INSERT INTO wrong_answers VALUES (1,2,'delegate');
INSERT INTO questions VALUES (2,'m1','Why should a database query usually stay IQueryable until execution?','The provider can translate the expression tree into SQL','IQueryable lets the provider compose and translate filtering and projection before materialization.');
INSERT INTO wrong_answers VALUES (2,0,'It always executes in memory');
INSERT INTO wrong_answers VALUES (2,1,'It disables tracking automatically');
INSERT INTO wrong_answers VALUES (2,2,'It avoids all network calls');
INSERT INTO questions VALUES (3,'m1','What can cause a managed memory leak?','Long-lived references keeping otherwise unused objects reachable','The GC cannot collect objects that remain reachable, such as objects retained by static events.');
INSERT INTO wrong_answers VALUES (3,0,'An object has no references');
INSERT INTO wrong_answers VALUES (3,1,'A value type is copied');
INSERT INTO wrong_answers VALUES (3,2,'The GC runs after a collection');
INSERT INTO questions VALUES (4,'m1','What is a common risk of blocking on async work with .Result?','Deadlocks or thread pool starvation','Blocking ties up threads and may deadlock with certain synchronization contexts.');
INSERT INTO wrong_answers VALUES (4,0,'It guarantees cancellation');
INSERT INTO wrong_answers VALUES (4,1,'It always executes in parallel');
INSERT INTO wrong_answers VALUES (4,2,'It changes Task into ValueTask');
INSERT INTO questions VALUES (5,'m1','When is ValueTask most useful?','A measured hot path that frequently completes synchronously','ValueTask can avoid allocations but adds complexity and should be chosen after measurement.');
INSERT INTO wrong_answers VALUES (5,0,'All asynchronous APIs');
INSERT INTO wrong_answers VALUES (5,1,'Every task that performs I/O');
INSERT INTO wrong_answers VALUES (5,2,'When multiple awaits are always required');
INSERT INTO questions VALUES (6,'m1','Which DI lifetime normally fits an EF Core DbContext in a web application?','Scoped','A scoped context is typically shared within one request and disposed at scope end.');
INSERT INTO wrong_answers VALUES (6,0,'Singleton');
INSERT INTO wrong_answers VALUES (6,1,'Static');
INSERT INTO wrong_answers VALUES (6,2,'Transient with global mutable state');
INSERT INTO questions VALUES (7,'m2','What is the usual ordering of authentication and authorization middleware?','Authentication before authorization','Authentication establishes identity; authorization evaluates access using that identity.');
INSERT INTO wrong_answers VALUES (7,0,'Authorization before authentication');
INSERT INTO wrong_answers VALUES (7,1,'Both after endpoint execution');
INSERT INTO wrong_answers VALUES (7,2,'Either order is always equivalent');
INSERT INTO questions VALUES (8,'m2','What does OpenID Connect add to OAuth 2.0?','An identity layer for authentication','OIDC defines authentication and identity claims on top of OAuth.');
INSERT INTO wrong_answers VALUES (8,0,'A relational database protocol');
INSERT INTO wrong_answers VALUES (8,1,'Encryption for every API response');
INSERT INTO wrong_answers VALUES (8,2,'A replacement for TLS');
INSERT INTO questions VALUES (9,'m2','What is the best use of rate limiting?','Protect capacity and mitigate excessive requests','Rate limiting constrains request volume and helps protect availability.');
INSERT INTO wrong_answers VALUES (9,0,'Replace all input validation');
INSERT INTO wrong_answers VALUES (9,1,'Store user passwords');
INSERT INTO wrong_answers VALUES (9,2,'Prevent every coding bug');
INSERT INTO questions VALUES (10,'m2','What should a global exception handler return for unknown errors?','A safe consistent error response with correlation information','Centralized handling logs details internally and avoids leaking sensitive information.');
INSERT INTO wrong_answers VALUES (10,0,'The entire stack trace to every user');
INSERT INTO wrong_answers VALUES (10,1,'A success response');
INSERT INTO wrong_answers VALUES (10,2,'A database connection string');
INSERT INTO questions VALUES (11,'m2','What is policy-based authorization suitable for?','Evaluating access requirements beyond a single role','Policies express reusable authorization requirements and handlers.');
INSERT INTO wrong_answers VALUES (11,0,'Encoding passwords');
INSERT INTO wrong_answers VALUES (11,1,'Replacing authentication');
INSERT INTO wrong_answers VALUES (11,2,'Performing SQL migrations');
INSERT INTO questions VALUES (12,'m3','Which query is most appropriate for a read-only EF Core list?','AsNoTracking with projection','No tracking avoids change tracking overhead; projection reduces transferred data.');
INSERT INTO wrong_answers VALUES (12,0,'Always Include every navigation');
INSERT INTO wrong_answers VALUES (12,1,'Tracking every entity in a singleton context');
INSERT INTO wrong_answers VALUES (12,2,'Calling SaveChanges after each read');
INSERT INTO questions VALUES (13,'m3','What can AsSplitQuery help mitigate?','Cartesian explosion from multiple collection includes','Split queries can reduce join multiplication at the cost of extra queries and possible consistency considerations.');
INSERT INTO wrong_answers VALUES (13,0,'Every possible race condition');
INSERT INTO wrong_answers VALUES (13,1,'SQL injection in raw strings');
INSERT INTO wrong_answers VALUES (13,2,'Missing indexes automatically');
INSERT INTO questions VALUES (14,'m3','What happens when a concurrency token changes before a tracked update?','SaveChanges can throw DbUpdateConcurrencyException','Optimistic concurrency compares expected tokens and reports conflicts.');
INSERT INTO wrong_answers VALUES (14,0,'EF always overwrites the newer row');
INSERT INTO wrong_answers VALUES (14,1,'The database is dropped');
INSERT INTO wrong_answers VALUES (14,2,'The entity becomes immutable');
INSERT INTO questions VALUES (15,'m3','Why use ExecuteUpdate for suitable set-based changes?','It updates matching rows without materializing tracked entities','ExecuteUpdate sends a direct set-based database update and bypasses change tracking.');
INSERT INTO wrong_answers VALUES (15,0,'It automatically updates every tracked instance');
INSERT INTO wrong_answers VALUES (15,1,'It replaces migrations');
INSERT INTO wrong_answers VALUES (15,2,'It always holds no locks');
INSERT INTO questions VALUES (16,'m4','What is a key trade-off of additional indexes?','Faster suitable reads but more write and storage overhead','Indexes must be maintained during writes and consume storage.');
INSERT INTO wrong_answers VALUES (16,0,'They eliminate all deadlocks');
INSERT INTO wrong_answers VALUES (16,1,'They always accelerate every query');
INSERT INTO wrong_answers VALUES (16,2,'They replace transactions');
INSERT INTO questions VALUES (17,'m4','How can deadlock risk often be reduced?','Access shared resources in a consistent order and keep transactions short','Consistent ordering reduces cyclic waits; brief transactions reduce lock duration.');
INSERT INTO wrong_answers VALUES (17,0,'Use random lock ordering');
INSERT INTO wrong_answers VALUES (17,1,'Increase every transaction duration');
INSERT INTO wrong_answers VALUES (17,2,'Disable error handling');
INSERT INTO questions VALUES (18,'m4','Which SQL feature ranks rows within each department without collapsing them?','ROW_NUMBER with PARTITION BY','Window functions compute results across partitions while retaining rows.');
INSERT INTO wrong_answers VALUES (18,0,'GROUP BY alone');
INSERT INTO wrong_answers VALUES (18,1,'TRUNCATE TABLE');
INSERT INTO wrong_answers VALUES (18,2,'DISTINCT alone');
INSERT INTO questions VALUES (19,'m4','What should you examine to understand a slow SQL query?','Actual execution plan and relevant runtime metrics','Plans show access paths, estimates versus actuals and potentially costly operators.');
INSERT INTO wrong_answers VALUES (19,0,'Only the query text length');
INSERT INTO wrong_answers VALUES (19,1,'The number of columns in another table');
INSERT INTO wrong_answers VALUES (19,2,'The server name');
INSERT INTO questions VALUES (20,'m5','Which LINQ operation groups customers sharing the same email?','GroupBy(c => c.Email)','GroupBy creates one group per key, allowing filtering by Count.');
INSERT INTO wrong_answers VALUES (20,0,'OrderBy(c => c.Email)');
INSERT INTO wrong_answers VALUES (20,1,'Take(1)');
INSERT INTO wrong_answers VALUES (20,2,'Select(c => c.Email) alone');
INSERT INTO questions VALUES (21,'m5','How do you get five customers with the highest sales totals?','OrderByDescending by total then Take(5)','Order before limiting so selection is based on the full dataset.');
INSERT INTO wrong_answers VALUES (21,0,'Take(5) then sort descending');
INSERT INTO wrong_answers VALUES (21,1,'GroupBy customer name only');
INSERT INTO wrong_answers VALUES (21,2,'OrderBy ascending then Take(5)');
INSERT INTO questions VALUES (22,'m5','What is the advantage of Any() over Count() > 0 for an enumerable?','Any can stop at the first match','Any can short-circuit once existence is established.');
INSERT INTO wrong_answers VALUES (22,0,'Any always enumerates all items');
INSERT INTO wrong_answers VALUES (22,1,'Any sorts the items');
INSERT INTO wrong_answers VALUES (22,2,'Any modifies the collection');
INSERT INTO questions VALUES (23,'m5','Which keys correctly group records by calendar month across multiple years?','Year and Month together','Grouping by month alone mixes the same month in different years.');
INSERT INTO wrong_answers VALUES (23,0,'Month only');
INSERT INTO wrong_answers VALUES (23,1,'Day only');
INSERT INTO wrong_answers VALUES (23,2,'Hour and minute');
INSERT INTO questions VALUES (24,'m6','What should you establish before choosing a system architecture?','Functional and nonfunctional requirements','Requirements and scale, reliability and security constraints drive architecture choices.');
INSERT INTO wrong_answers VALUES (24,0,'A vendor before constraints are known');
INSERT INTO wrong_answers VALUES (24,1,'The database schema without requirements');
INSERT INTO wrong_answers VALUES (24,2,'A fixed number of microservices');
INSERT INTO questions VALUES (25,'m6','When downstream service errors persist, what does a circuit breaker do?','Temporarily stops calls to allow recovery','Circuit breakers avoid repeatedly invoking an unhealthy dependency and can probe recovery.');
INSERT INTO wrong_answers VALUES (25,0,'Retries indefinitely without delay');
INSERT INTO wrong_answers VALUES (25,1,'Deletes messages');
INSERT INTO wrong_answers VALUES (25,2,'Guarantees no further failures');
INSERT INTO questions VALUES (26,'m6','Why use an API gateway?','Centralize routing and suitable cross-cutting concerns','Gateways can route requests, enforce policies and simplify the client interface.');
INSERT INTO wrong_answers VALUES (26,0,'Replace every internal service database');
INSERT INTO wrong_answers VALUES (26,1,'Guarantee exactly-once delivery');
INSERT INTO wrong_answers VALUES (26,2,'Store all domain logic in one place');
INSERT INTO questions VALUES (27,'m6','What should a transfer system consider to avoid double charging?','Idempotent requests, consistency and auditable transactions','Money movement requires explicit correctness guarantees, auditability and retry safety.');
INSERT INTO wrong_answers VALUES (27,0,'Unbounded client retries with no identifier');
INSERT INTO wrong_answers VALUES (27,1,'Two independent updates without recovery');
INSERT INTO wrong_answers VALUES (27,2,'Cache all balances forever');
INSERT INTO questions VALUES (28,'m7','Which Azure service fits durable queue-based enterprise messaging?','Azure Service Bus','Service Bus supports queues and topics for brokered messaging.');
INSERT INTO wrong_answers VALUES (28,0,'Azure Key Vault');
INSERT INTO wrong_answers VALUES (28,1,'Azure SQL Database');
INSERT INTO wrong_answers VALUES (28,2,'Azure App Service');
INSERT INTO questions VALUES (29,'m7','Which Azure service should store production secrets?','Key Vault','Key Vault manages secrets and supports controlled access.');
INSERT INTO wrong_answers VALUES (29,0,'Application Insights logs');
INSERT INTO wrong_answers VALUES (29,1,'Public blob containers');
INSERT INTO wrong_answers VALUES (29,2,'Source code');
INSERT INTO questions VALUES (30,'m7','Which service is typically suited to event-driven serverless functions?','Azure Functions','Functions can execute code on triggers such as messages, HTTP and timers.');
INSERT INTO wrong_answers VALUES (30,0,'Azure SQL');
INSERT INTO wrong_answers VALUES (30,1,'Azure DNS');
INSERT INTO wrong_answers VALUES (30,2,'Azure Key Vault');
INSERT INTO questions VALUES (31,'m7','Which service provides application telemetry and distributed tracing capabilities?','Application Insights','Application Insights helps collect and investigate application telemetry.');
INSERT INTO wrong_answers VALUES (31,0,'Azure Storage alone');
INSERT INTO wrong_answers VALUES (31,1,'Azure Key Vault');
INSERT INTO wrong_answers VALUES (31,2,'Azure Virtual Network alone');
INSERT INTO questions VALUES (32,'m8','What is the purpose of an outbox pattern?','Atomically persist business changes and outbound events','The outbox records events with business writes; a relay publishes them later.');
INSERT INTO wrong_answers VALUES (32,0,'Send events before every transaction commits');
INSERT INTO wrong_answers VALUES (32,1,'Prevent all duplicate delivery');
INSERT INTO wrong_answers VALUES (32,2,'Replace databases with a message broker');
INSERT INTO questions VALUES (33,'m8','How should a consumer handle duplicated delivery?','Deduplicate using stable message IDs or idempotent processing','At-least-once delivery means consumers must tolerate repeats.');
INSERT INTO wrong_answers VALUES (33,0,'Process every message as unique');
INSERT INTO wrong_answers VALUES (33,1,'Always reject retried messages');
INSERT INTO wrong_answers VALUES (33,2,'Acknowledge before doing work without recovery');
INSERT INTO questions VALUES (34,'m8','What is a dead-letter queue for?','Messages that cannot be successfully processed under configured rules','DLQs isolate problematic messages for investigation and possible controlled replay.');
INSERT INTO wrong_answers VALUES (34,0,'All successfully handled messages');
INSERT INTO wrong_answers VALUES (34,1,'Persisting every application secret');
INSERT INTO wrong_answers VALUES (34,2,'Choosing API response formats');
INSERT INTO questions VALUES (35,'m8','What is a saga commonly used for?','Coordinating local transactions and compensations across services','Sagas coordinate multiple local transactions and use compensating actions when appropriate.');
INSERT INTO wrong_answers VALUES (35,0,'Implementing a single in-process lock');
INSERT INTO wrong_answers VALUES (35,1,'Forcing every service into one database');
INSERT INTO wrong_answers VALUES (35,2,'Guaranteeing ACID across unrelated databases');
INSERT INTO questions VALUES (36,'m9','Which pattern selects interchangeable algorithms at runtime?','Strategy','Strategy encapsulates algorithms behind interchangeable interfaces.');
INSERT INTO wrong_answers VALUES (36,0,'Singleton');
INSERT INTO wrong_answers VALUES (36,1,'Adapter');
INSERT INTO wrong_answers VALUES (36,2,'Observer');
INSERT INTO questions VALUES (37,'m9','Which pattern adapts an incompatible interface to an expected one?','Adapter','An adapter translates one interface into another expected by the client.');
INSERT INTO wrong_answers VALUES (37,0,'Factory');
INSERT INTO wrong_answers VALUES (37,1,'Decorator');
INSERT INTO wrong_answers VALUES (37,2,'Repository');
INSERT INTO questions VALUES (38,'m9','Which pattern adds behavior without modifying the wrapped implementation?','Decorator','Decorators wrap an object implementing the same interface to add behavior.');
INSERT INTO wrong_answers VALUES (38,0,'Factory');
INSERT INTO wrong_answers VALUES (38,1,'Unit of Work');
INSERT INTO wrong_answers VALUES (38,2,'Singleton');
INSERT INTO questions VALUES (39,'m9','Why use a mediator?','Reduce direct coupling between interacting components','A mediator coordinates interactions and can reduce direct dependencies, but adds indirection.');
INSERT INTO wrong_answers VALUES (39,0,'Eliminate all dependencies');
INSERT INTO wrong_answers VALUES (39,1,'Guarantee synchronous execution');
INSERT INTO wrong_answers VALUES (39,2,'Replace all domain logic');
INSERT INTO questions VALUES (40,'m10','Which principle says a class should have one reason to change?','Single Responsibility','SRP focuses a module on one coherent responsibility or reason to change.');
INSERT INTO wrong_answers VALUES (40,0,'Open/Closed');
INSERT INTO wrong_answers VALUES (40,1,'Liskov Substitution');
INSERT INTO wrong_answers VALUES (40,2,'Interface Segregation');
INSERT INTO questions VALUES (41,'m10','Which principle favors extending behavior without modifying stable existing code?','Open/Closed','OCP encourages appropriate extension points over repeated changes.');
INSERT INTO wrong_answers VALUES (41,0,'Single Responsibility');
INSERT INTO wrong_answers VALUES (41,1,'Liskov Substitution');
INSERT INTO wrong_answers VALUES (41,2,'Interface Segregation');
INSERT INTO questions VALUES (42,'m10','Which principle says derived implementations should preserve the base contract?','Liskov Substitution','Subtypes must be usable wherever their base type is expected without breaking expectations.');
INSERT INTO wrong_answers VALUES (42,0,'Dependency Inversion');
INSERT INTO wrong_answers VALUES (42,1,'Open/Closed');
INSERT INTO wrong_answers VALUES (42,2,'Single Responsibility');
INSERT INTO questions VALUES (43,'m10','Which principle favors small client-specific interfaces?','Interface Segregation','Clients should not be forced to depend on methods they do not use.');
INSERT INTO wrong_answers VALUES (43,0,'Liskov Substitution');
INSERT INTO wrong_answers VALUES (43,1,'Single Responsibility');
INSERT INTO wrong_answers VALUES (43,2,'Open/Closed');
INSERT INTO questions VALUES (44,'m10','Which principle directs high-level policy to depend on abstractions rather than concrete details?','Dependency Inversion','DIP separates core policy from implementation details through abstraction.');
INSERT INTO wrong_answers VALUES (44,0,'Liskov Substitution');
INSERT INTO wrong_answers VALUES (44,1,'Open/Closed');
INSERT INTO wrong_answers VALUES (44,2,'Interface Segregation');
INSERT INTO questions VALUES (45,'m11','What does STAR stand for?','Situation, Task, Action, Result','STAR structures a specific behavioral example and emphasizes your actions and outcomes.');
INSERT INTO wrong_answers VALUES (45,0,'Scope, Time, Architecture, Risk');
INSERT INTO wrong_answers VALUES (45,1,'Strategy, Test, Analysis, Review');
INSERT INTO wrong_answers VALUES (45,2,'Stakeholder, Team, Agreement, Report');
INSERT INTO questions VALUES (46,'m11','How should a technical lead address a repeated code-quality issue?','Coach constructively, agree on standards and follow up','Constructive feedback and agreed improvement steps build capability.');
INSERT INTO wrong_answers VALUES (46,0,'Publicly blame the developer');
INSERT INTO wrong_answers VALUES (46,1,'Rewrite all work without explanation');
INSERT INTO wrong_answers VALUES (46,2,'Ignore the issue until release');
INSERT INTO questions VALUES (47,'m11','How should technical debt be communicated to stakeholders?','Explain business impact, risk and realistic mitigation options','Link technical concerns to reliability, delivery and business outcomes.');
INSERT INTO wrong_answers VALUES (47,0,'Demand refactoring without context');
INSERT INTO wrong_answers VALUES (47,1,'Hide it from planning');
INSERT INTO wrong_answers VALUES (47,2,'Promise every debt item will be fixed immediately');
INSERT INTO questions VALUES (48,'m11','What is the best way to handle an impossible deadline?','Clarify priorities, communicate trade-offs and propose feasible scope','Transparent negotiation makes risk and scope decisions explicit.');
INSERT INTO wrong_answers VALUES (48,0,'Commit silently regardless of risk');
INSERT INTO wrong_answers VALUES (48,1,'Remove all testing without discussion');
INSERT INTO wrong_answers VALUES (48,2,'Blame another team');
INSERT INTO questions VALUES (49,'m12','In Clean Architecture, which direction should dependencies point?','Toward core business rules','Core policy stays independent of outer infrastructure and presentation details.');
INSERT INTO wrong_answers VALUES (49,0,'From the domain toward infrastructure frameworks');
INSERT INTO wrong_answers VALUES (49,1,'Only toward the database');
INSERT INTO wrong_answers VALUES (49,2,'Always toward the UI');
INSERT INTO questions VALUES (50,'m12','What is the distinction between a unit and an integration test?','Unit tests isolate behavior; integration tests exercise component interactions','Unit tests check isolated units while integration tests cover meaningful component interactions.');
INSERT INTO wrong_answers VALUES (50,0,'Unit tests always use a real database');
INSERT INTO wrong_answers VALUES (50,1,'Integration tests never require dependencies');
INSERT INTO wrong_answers VALUES (50,2,'They are identical');
INSERT INTO questions VALUES (51,'m12','What is a Kubernetes deployment useful for?','Managing desired replica state and rolling updates','Deployments reconcile desired state for replicated pods.');
INSERT INTO wrong_answers VALUES (51,0,'Issuing JWTs');
INSERT INTO wrong_answers VALUES (51,1,'Replacing source control');
INSERT INTO wrong_answers VALUES (51,2,'Storing plain-text production passwords');
INSERT INTO questions VALUES (52,'m12','What is a main benefit of CQRS?','Separating write commands and read queries when their needs differ','CQRS separates read and write models when complexity and workload justify it.');
INSERT INTO wrong_answers VALUES (52,0,'Ensuring every system requires two databases');
INSERT INTO wrong_answers VALUES (52,1,'Eliminating all consistency trade-offs');
INSERT INTO wrong_answers VALUES (52,2,'Replacing authorization');
INSERT INTO questions VALUES (53,'m12','What is the role of observability in production?','Understand system behavior through metrics, logs and traces','Observability helps diagnose and understand behavior across services.');
INSERT INTO wrong_answers VALUES (53,0,'Prevent every failure in advance');
INSERT INTO wrong_answers VALUES (53,1,'Replace security testing');
INSERT INTO wrong_answers VALUES (53,2,'Store passwords for debugging');
INSERT INTO questions VALUES (54,'m13','What is a strong senior-level technical interview answer?','Concept, concrete experience, trade-offs and outcome','Senior candidates should explain practical decisions, constraints and reasoning.');
INSERT INTO wrong_answers VALUES (54,0,'Definitions only');
INSERT INTO wrong_answers VALUES (54,1,'A list of acronyms');
INSERT INTO wrong_answers VALUES (54,2,'An unsupported guarantee');
INSERT INTO questions VALUES (55,'m13','Which preparation best demonstrates leadership experience?','Prepare real examples using STAR with measurable outcomes where available','Concrete examples show ownership, judgment and communication.');
INSERT INTO wrong_answers VALUES (55,0,'Memorize fictional stories');
INSERT INTO wrong_answers VALUES (55,1,'Avoid discussing disagreements');
INSERT INTO wrong_answers VALUES (55,2,'List every technology without context');
INSERT INTO questions VALUES (56,'m13','What is a useful first step in a system design question?','Clarify requirements and assumptions','Requirements guide appropriate design trade-offs.');
INSERT INTO wrong_answers VALUES (56,0,'Immediately draw a fixed microservice design');
INSERT INTO wrong_answers VALUES (56,1,'Promise unlimited scalability');
INSERT INTO wrong_answers VALUES (56,2,'Select a cloud service without context');
COMMIT;
