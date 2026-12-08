Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B483606A31D
	for <op-tee@archiver.kernel.org>; Tue,  8 Dec 2026 08:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=lOQpsmME
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 9D2B9503A8
	for <op-tee@archiver.kernel.org>; Tue,  8 Dec 2026 08:49:28 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=fail reason="signature verification failed" (2048-bit key; unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=lOQpsmME;
	dkim-atps=neutral
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 2FBA04551E
	for <op-tee@lists.trustedfirmware.org>; Tue,  8 Dec 2026 08:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=847r3u4ctIBwJakf3kve6UzBUN8tBZQJEiSRHtXBUF0=; t=1796718780; x=1797582780;
	b=lOQpsmMEIcVGxb2LGKPehj+sKitfVhM3/s7EcwnFSuuYdf3NULHCm+y2otmAvkW3KVOna0TXocJ
	Od6oVGr5Gc26Kb4zJ4PH4jIStvm2+R8cXftoXq+CEeNY3L+VK/4I3U8DJo2B1CtyFidujJQ+9weNA
	425FhfUGcMMSDXVWeaNpksPzAdro8ZFObJ4SLCxv/NjQ0fuUkAzI9gGp6gRQOGoE2lq5ztjYpwKu7
	wnFnt3PbVNuwvIk6mRQkVxHTm5mrKmhLcvsFgqB3yaEniA0bx2TJEXStUVAZ13UbYUx1gP1UAwwC5
	u4ZfwrbcKoEtyduqbJBW5coIWkoTcUvhsRGw==;
Received: from [167.220.238.219] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xaqcx-005w1B-AV;
	Tue, 08 Dec 2026 03:32:47 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Date: Tue, 08 Dec 2026 13:47:29 +0530
Subject: [PATCH v2 11/15] powercap/dtpm_cpu, hotplug: Update name &
 callback to match the hotplug state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-cpuhp-state-names-v2-11-c358f263e6de@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
To: Jassi Brar <jassisinghbrar@gmail.com>,
 Michal Simek <michal.simek@amd.com>,
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Anup Patel <apatel@ventanamicro.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Caleb James DeLisle <cjd@cjdns.fr>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Chris Packham <chris.packham@alliedtelesis.co.nz>,
 Markus Stockhausen <markus.stockhausen@gmx.de>,
 Sander Vanheule <sander@svanheule.net>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Christian Loehle <christian.loehle@arm.com>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@rivosinc.com>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>,
 Sumit Garg <sumit.garg@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>,
 Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>
X-Mailer: b4 0.13.0
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.30 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DMARC_POLICY_ALLOW(-0.50)[mit.edu,none];
	R_DKIM_ALLOW(-0.20)[outgoing.csail.mit.edu:s=test20231205];
	R_SPF_ALLOW(-0.20)[+ip4:128.30.0.0/15];
	ONCE_RECEIVED(0.20)[];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:3, ipnet:128.30.0.0/15, country:US];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com,amd.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,bootlin.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,brainfault.org,rivosinc.com,linaro.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[mit.edu:dkim];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[78];
	DNSWL_BLOCKED(0.00)[128.30.2.78:from];
	ALIAS_RESOLVED(0.00)[];
	DKIM_TRACE(0.00)[outgoing.csail.mit.edu:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 2FBA04551E
X-Spamd-Bar: --
X-MailFrom: srivatsa@csail.mit.edu
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: BU3SZZF5M7HBCPETXP24PGJFKBTIOILI
X-Message-ID-Hash: BU3SZZF5M7HBCPETXP24PGJFKBTIOILI
X-Mailman-Approved-At: Tue, 08 Dec 2026 08:43:59 +0000
CC: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/BU3SZZF5M7HBCPETXP24PGJFKBTIOILI/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The powercap dtpm_cpu driver registers a CPU hotplug teardown callback
at CPUHP_AP_DTPM_CPU_DEAD, but names the state "dtpm_cpu:offline". This
is misleading because the 'offline' suffix denotes the (teardown-only
state within the) ONLINE section, and not the PREPARE section where this
callback actually runs.

Rename it to "dtpm_cpu:dead", following the naming convention documented
in Documentation/core-api/cpu_hotplug.rst.

Also, rename the registered CPU hotplug teardown callback to match the
state that it is associated with.

No functional change intended, except for the update to the name string,
which gets reflected in sysfs output and instrumentation.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
---
 drivers/powercap/dtpm_cpu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/powercap/dtpm_cpu.c b/drivers/powercap/dtpm_cpu.c
index 21355db6419d..39dd07bf0380 100644
--- a/drivers/powercap/dtpm_cpu.c
+++ b/drivers/powercap/dtpm_cpu.c
@@ -167,7 +167,7 @@ static struct dtpm_ops dtpm_ops = {
 	.release	 = pd_release,
 };
 
-static int cpuhp_dtpm_cpu_offline(unsigned int cpu)
+static int cpuhp_dtpm_cpu_dead(unsigned int cpu)
 {
 	struct dtpm_cpu *dtpm_cpu;
 
@@ -292,8 +292,8 @@ static int dtpm_cpu_init(void)
 	 * callbacks at different moments when the CPU online mask is
 	 * consistent with the power numbers we want to update.
 	 */
-	ret = cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:offline",
-				NULL, cpuhp_dtpm_cpu_offline);
+	ret = cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:dead",
+				NULL, cpuhp_dtpm_cpu_dead);
 	if (ret < 0)
 		return ret;
 

-- 
2.43.0

