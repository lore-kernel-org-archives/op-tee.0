Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77545606A32D
	for <op-tee@archiver.kernel.org>; Tue,  8 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=mvX/X41F
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id C67C945512
	for <op-tee@archiver.kernel.org>; Tue,  8 Dec 2026 08:43:55 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=fail reason="signature verification failed" (2048-bit key; unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=mvX/X41F;
	dkim-atps=neutral
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5A8B54439F
	for <op-tee@lists.trustedfirmware.org>; Tue,  8 Dec 2026 08:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=6OsUt29iBcW272RbWrFxLV4yb7awhz8lz4z39bTbnbY=; t=1796718581; x=1797582581;
	b=mvX/X41FHemsQEInNTBpX5anipCvFJMk7BmBrMeLp2MKDdJXfahOe/Dcqc4OMyCZYntRcW2k+dt
	7XMF00xk2i+h0CLbTnGHBtjqx9gT1sPWWuge7Aqe6o0gebrWpGyagt2JS66q6Y45OQEG3yVwBFQzs
	ulHSAV56EhiCZhzVZmtKAWLf4fwE37hXrZqzDLhNoZQAg6SS0ad2Tsz2qx5lH0eLAYO1ZMn4gFRDN
	DXHzqoAnccXTBMx4Z0AEb80jmz4aFkm1+PurBN1p/mvb0WnuyscuKit2dlRehBjLDRJFSiTpUQQyI
	XYO6i4Qyo/Gf/JfSeoDg5ck5XYvI+NGHnrew==;
Received: from [167.220.238.219] (helo=[127.0.1.1])
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xaqZX-005w1B-QM;
	Tue, 08 Dec 2026 03:29:16 -0500
From: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Subject: [PATCH v2 00/15] treewide, cpu/hotplug: Align state and callback
 names with their sections
Date: Tue, 08 Dec 2026 13:47:18 +0530
Message-Id: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAA+9F2sC/4WNTQ6CMBCFr0Jm7RA6KCauvAdhUcook8hPOoVoS
 O9u7QVM3uZ7eT8HKHthhVtxgOddVJY5AZ0KcKOdn4wyJAaqqDFUnfEhb3TrNq6owQbG2U6seOl
 7S1nXHlJ39ZyCebftEo+iYfGffLObn/tvcTdYYU3cUN0Yx2a4O7XyKicJJQ8bdDHGL/QyNuG+A
 AAA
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
X-Rspamd-Queue-Id: 5A8B54439F
X-Spamd-Bar: --
X-MailFrom: srivatsa@csail.mit.edu
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: F7T3NHS6VB7QCB2L2ZR43LQR5FFTV66Z
X-Message-ID-Hash: F7T3NHS6VB7QCB2L2ZR43LQR5FFTV66Z
X-Mailman-Approved-At: Tue, 08 Dec 2026 08:43:50 +0000
CC: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/F7T3NHS6VB7QCB2L2ZR43LQR5FFTV66Z/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CPU hotplug state names should identify the section in which their
callbacks execute. Documentation/core-api/cpu_hotplug.rst distinguishes
PREPARE callbacks on a control CPU, STARTING callbacks on the hotplugged
CPU with interrupts disabled, and ONLINE callbacks in that CPU's hotplug
thread with interrupts and preemption enabled.

Currently, several CPU hotplug state registrations use name suffixes
that are mismatched from the sections where their callbacks actually
run. For example, the ZynqMP IPI mailbox driver registers
CPUHP_AP_ONLINE_DYN callbacks under "mailbox/sgi:starting". Hence, such
names can be misleading (ex: as viewed from
/sys/devices/system/cpu/hotplug/states) about the callbacks' execution
context. Callback function names can be similarly misleading even when
the registered state-name strings match with their hotplug state and
section.

This series corrects state-name strings and related callback identifiers
across the tree to fix mismatched instances.

No functional change is intended, apart from the renamed strings and
symbols appearing in sysfs output and instrumentation.

Thank you very much!

---
Changes in v2:
- Dropped the "Fixes" tag from all the patches (Prasanna, Rafael,
  Thomas)
- Split the cpuidle patch into two, for easier routing (Rafael)
- Link to v1: https://lore.kernel.org/r/20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu

---
Srivatsa S. Bhat (Microsoft) (15):
      mailbox/zynqmp, cpu/hotplug: Update name & callbacks to match their hotplug states
      soc/xilinx, cpu/hotplug: Update name & callbacks to match their hotplug states
      riscv, cpu/hotplug: Update name & callbacks to match their hotplug states
      clocksource/drivers, hotplug: Update name & callbacks to match their hotplug states
      cpuidle/psci, cpu/hotplug: Update name & callbacks to match their hotplug states
      cpuidle/riscv, cpu/hotplug: Update name & callbacks to match their hotplug states
      firmware/arm_ffa, cpu/hotplug: Update name to match the hotplug state
      coresight, cpu/hotplug: Update name & callbacks to match their hotplug states
      irqchip/riscv-aplic, hotplug: Update name & callbacks to match their hotplug states
      leds/trigger/cpu, hotplug: Update name & callbacks to match their hotplug states
      powercap/dtpm_cpu, hotplug: Update name & callback to match the hotplug state
      optee, cpu/hotplug: Update name to match the CPU hotplug state
      debugobjects, cpu/hotplug: Update name & callback to match the hotplug state
      csky, cpu/hotplug: Update name & callbacks to match their hotplug state
      cpuidle/s390, cpu/hotplug: Update teardown callback to match its hotplug state

 arch/csky/kernel/perf_event.c                | 10 +++++-----
 arch/riscv/kernel/cpu.c                      |  6 +++---
 drivers/clocksource/timer-econet-en751221.c  |  6 +++---
 drivers/clocksource/timer-nxp-pit.c          |  6 +++---
 drivers/clocksource/timer-nxp-stm.c          |  6 +++---
 drivers/clocksource/timer-rtl-otto.c         |  2 +-
 drivers/clocksource/timer-rzn1.c             | 10 +++++-----
 drivers/cpuidle/cpuidle-psci.c               | 10 +++++-----
 drivers/cpuidle/cpuidle-riscv-sbi.c          | 10 +++++-----
 drivers/cpuidle/cpuidle-s390.c               |  4 ++--
 drivers/firmware/arm_ffa/driver.c            |  2 +-
 drivers/hwtracing/coresight/coresight-core.c |  6 +++---
 drivers/irqchip/irq-riscv-aplic-direct.c     | 10 +++++-----
 drivers/leds/trigger/ledtrig-cpu.c           |  8 ++++----
 drivers/mailbox/zynqmp-ipi-mailbox.c         |  8 ++++----
 drivers/powercap/dtpm_cpu.c                  |  6 +++---
 drivers/soc/xilinx/xlnx_event_manager.c      |  8 ++++----
 drivers/tee/optee/smc_abi.c                  |  2 +-
 lib/debugobjects.c                           |  6 +++---
 19 files changed, 63 insertions(+), 63 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261204-fix-cpuhp-state-names-5bba2ba2ba7b

Regards,
Srivatsa

