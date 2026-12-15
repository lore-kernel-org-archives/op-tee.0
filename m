Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A194E606A31D
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 08:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=vkTIVxwU
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 0214C50353
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 08:22:15 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=fail reason="signature verification failed" (2048-bit key; unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=vkTIVxwU;
	dkim-atps=neutral
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 82BC44D9C0
	for <op-tee@lists.trustedfirmware.org>; Tue, 15 Dec 2026 10:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pI2yx7B7RgdoduBDR2VG+OLJAmeKMvyPMdtidILJHSs=; t=1797332227; x=1798196227;
	b=vkTIVxwU8N+lVsimq+fl6F9wyy0k+dqibfOJZwQ8nDGCTrzkagKCPrGZVeG1hMMbnxg+EbraQLQ
	/Mft6gUdDzr/jO53aImlMJI6flXLFJP75NLx4C7qxuwlyaQ1MtGYCK+9O6DUJk2wr8Xo+nsIHDErk
	zteTeNOhYuTlQNFWFr9vpIiMbyvFhkEC7Vn73s9jAvjmcgLuVLtCwynezP2yWYKQkKa3odUrNbOkj
	0iwVpwywd5haSpfmfkequDm49AhHyfN+ktQNtS14tZO1cMgKay40V19VHM/f3JDj960zV2jUQv/th
	4GmJRE5w8Jod0gdlPjSlztnRmuL/EOXETkWA==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdQCr-009DgX-1E;
	Tue, 15 Dec 2026 05:56:29 -0500
Date: Tue, 15 Dec 2026 16:26:03 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 10/15] leds/trigger/cpu, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <ayEcw7JiXovulerM@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-10-c358f263e6de@csail.mit.edu>
 <20261208100152.GS12361@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208100152.GS12361@kernel.org>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.30 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[mit.edu:dkim];
	DMARC_POLICY_ALLOW(-0.50)[mit.edu,none];
	R_SPF_ALLOW(-0.20)[+ip4:128.30.0.0/15];
	R_DKIM_ALLOW(-0.20)[outgoing.csail.mit.edu:s=test20231205];
	ONCE_RECEIVED(0.20)[];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:3, ipnet:128.30.0.0/15, country:US];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,amd.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,bootlin.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,brainfault.org,rivosinc.com,linaro.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com,vger.kernel.org,lists.infradead.org,st-md-mailman.stormreply.com,lists.linaro.org,lists.trustedfirmware.org,linux.microsoft.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_GT_50(0.00)[77];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[outgoing.csail.mit.edu:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 82BC44D9C0
X-Spamd-Bar: ---
X-MailFrom: srivatsa@csail.mit.edu
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: BCYNOYYA52YYVHZHMFOJJ3PJQ7NOPYFB
X-Message-ID-Hash: BCYNOYYA52YYVHZHMFOJJ3PJQ7NOPYFB
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:21:40 +0000
CC: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wyso
 cki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hun
 ter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/BCYNOYYA52YYVHZHMFOJJ3PJQ7NOPYFB/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee,

On Tue, Dec 08, 2026 at 10:01:52AM +0000, Lee Jones wrote:
> I'm not against the patch necessarily, but all of your subject lines are
> whack!  Please use Git and align with the subsystems that you're
> submitting to:
> 
> `git log --oneline -- <subsystem>`
> 

Thank you for the review! Even Sashiko suggested using a subject prefix like
this for this particular patch: "leds: trigger: ledtrig-cpu:". I'll make that
change in the next version.

(However, git log for this particular file does show at least 3 other upstream
commits which used the same prefix that I used originally (leds/trigger/cpu),
but I guess they were probably the odd ones out rather than representations of
the accepted convention for this subsystem).

Thank you!

Regards,
Srivatsa

> On Tue, 08 Dec 2026, Srivatsa S. Bhat (Microsoft) wrote:
> 
> > The CPU LED trigger registers its CPU hotplug callbacks at
> > CPUHP_AP_ONLINE_DYN, but names the state "leds/trigger:starting".
> > This is misleading because the 'starting' suffix denotes the earlier,
> > interrupts-disabled STARTING section, and not the ONLINE section.
> > 
> > Rename it to "leds/trigger:online", following the naming convention
> > documented in Documentation/core-api/cpu_hotplug.rst.
> > 
> > Also, rename the registered CPU hotplug startup and teardown callbacks
> > to match the states that they are associated with.
> > 
> > No functional change intended, except for the update to the name string,
> > which gets reflected in sysfs output and instrumentation.
> > 
> > Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> > Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> > ---
> >  drivers/leds/trigger/ledtrig-cpu.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/leds/trigger/ledtrig-cpu.c b/drivers/leds/trigger/ledtrig-cpu.c
> > index 679323c2ccda..5e3cb6c98843 100644
> > --- a/drivers/leds/trigger/ledtrig-cpu.c
> > +++ b/drivers/leds/trigger/ledtrig-cpu.c
> > @@ -120,13 +120,13 @@ static struct syscore ledtrig_cpu_syscore = {
> >  	.ops = &ledtrig_cpu_syscore_ops,
> >  };
> >  
> > -static int ledtrig_online_cpu(unsigned int cpu)
> > +static int ledtrig_cpu_online(unsigned int cpu)
> >  {
> >  	ledtrig_cpu(CPU_LED_START);
> >  	return 0;
> >  }
> >  
> > -static int ledtrig_prepare_down_cpu(unsigned int cpu)
> > +static int ledtrig_cpu_offline(unsigned int cpu)
> >  {
> >  	ledtrig_cpu(CPU_LED_STOP);
> >  	return 0;
> > @@ -163,8 +163,8 @@ static int __init ledtrig_cpu_init(void)
> >  
> >  	register_syscore(&ledtrig_cpu_syscore);
> >  
> > -	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "leds/trigger:starting",
> > -				ledtrig_online_cpu, ledtrig_prepare_down_cpu);
> > +	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "leds/trigger:online",
> > +				ledtrig_cpu_online, ledtrig_cpu_offline);
> >  	if (ret < 0)
> >  		pr_err("CPU hotplug notifier for ledtrig-cpu could not be registered: %d\n",
> >  		       ret);
> > 
> > -- 
> > 2.43.0
> > 
> 
