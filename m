Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0CC606A32D
	for <op-tee@archiver.kernel.org>; Fri,  4 Dec 2026 12:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=ISSYWpNe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGY7tK6r
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id D24C7456EE
	for <op-tee@archiver.kernel.org>; Fri,  4 Dec 2026 12:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796388000;
	bh=eEy/TngEhGcr+xids+DWLBFK9qTZOBVgzDHMwIby+jg=;
	h=References:In-Reply-To:Date:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=ISSYWpNeP8eZA3HpoeEp8vKkvFm1zl4//lrD2dIg9igWRNcwx4QRFg1ijGEQW0Wsz
	 VVQ0DK86vzXo0c+kEPgIstp/tWrVYnXB5Cmedgsy8kUsNl13FhZdUzYAauYoO+vtZH
	 lm0aqPRTaW4K0f++svr2xcVv/UrAQ3JeaQGZUGB9qsbYs7Ij5h0KzDQKTAUAtnkjTG
	 KaVrDej7w7rR094ocOL95SnXkLClEFU6lK0jbtv2KR++TKIBEQirsu2S9DRTJSe+w6
	 1UBYHhv/6Yd0r3Q+HL6+YZ7VLCrLQvUd0u2JUX5fHGza+qNv9dKr+MNNtEwk67R9uS
	 P5HMg2J8wZ/4A==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 2388F44E43
	for <op-tee@lists.trustedfirmware.org>; Fri,  4 Dec 2026 12:39:55 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGY7tK6r;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7306946147
	for <op-tee@lists.trustedfirmware.org>; Fri,  4 Dec 2026 12:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 581411F0093A
	for <op-tee@lists.trustedfirmware.org>; Fri,  4 Dec 2026 12:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387994;
	bh=im0hMIkpTEYMcpZ8VGz4ik5jluaiuyHnHe44m7tXjg8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZGY7tK6rrwgrw3RtbJCp5D1133CsBu5egqVCpHoO1Ipn/R5lphxK++TycomIpfNtW
	 I3WJjrE9Vse2mSStP63E/V2BVS6fEl79AI7UAo59NsNuVID8ijpL2H9DVCFNMIQcgy
	 0QBnpo0EfUM/8VbZZgGYvgciSaKUTCQbOeSuHzGV4iP+ltjrhZu7P+K5qmIz5jc/5i
	 B/BSTSt6hAprpWFpMEy+PalElTTbNMBWEodlBHQsxrlxYeLYvnWYs7ilKBy2cCoZex
	 NviWvfztUQz8mY5aoxOGxN9SqJEU+kwHSu3jiNdsE/j3UkNSxrENy1SOoUA7GIx2O6
	 ILwGZPWOqd2Tw==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so679931e87.1
        for <op-tee@lists.trustedfirmware.org>; Fri, 04 Dec 2026 04:39:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHdYtdpwZb9EBsHLCf7OGO0oBI5WpQtgOLHSuXbvuF2ORiATDqBjqtaCTBgJzfIAwNNdNLbGlo=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9wWsH8b0cczVdtu7sAx7xDaw/9Z3l85UVNpTK84RRBo8g/KVWD
	/6I3k7dJV+Cx8V5xQ5n2/mLKUNCY/jnQvDX/6VutrSt/dcd/+7JP0ckoRhpwGfO2FTziJacQByu
	Pih/x5L41lJaL1sDylpCHp0+Xa9xyKsM=
X-Received: by 2002:a05:6512:3c92:b0:5c1:4974:c15e with SMTP id
 2adb3069b0e04-5c3861c9e26mr561455e87.52.1796387992758; Fri, 04 Dec 2026
 04:39:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu> <20261204-fix-cpuhp-state-names-v1-5-32e62361ce1d@csail.mit.edu>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-5-32e62361ce1d@csail.mit.edu>
Date: Fri, 4 Dec 2026 13:39:39 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
X-Gm-Features: Aa3M54rIIP06jYka1nodIcMnd9jQiS99LO3HOgJF5Y_Q686NBBlf4SHoHehmnIk
Message-ID: <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
Subject: Re: [PATCH 05/14] cpuidle, cpu/hotplug: Update name & callbacks to
 match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.60 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31];
	RCVD_IN_DNSWL_LOW(-0.10)[172.234.252.31:from];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	FREEMAIL_CC(0.00)[gmail.com,amd.com,xilinx.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,bootlin.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,brainfault.org,rivosinc.com,linaro.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com,vger.kernel.org,lists.infradead.org,st-md-mailman.stormreply.com,lists.linaro.org,lists.trustedfirmware.org,linux.microsoft.com];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	MISSING_XM_UA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_GT_50(0.00)[82];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 2388F44E43
X-Spamd-Bar: ------
Message-ID-Hash: USOOMKEQZ5M63IXTUEZC2JBKP5TRUJBA
X-Message-ID-Hash: USOOMKEQZ5M63IXTUEZC2JBKP5TRUJBA
X-MailFrom: rafael@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, Lor
 enzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Etienne Carriere <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arn
 aldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.m
 icrosoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/USOOMKEQZ5M63IXTUEZC2JBKP5TRUJBA/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: "Rafael J. Wysocki (Intel) via OP-TEE" <op-tee@lists.trustedfirmware.org>
Reply-To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 8:18=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The PSCI and RISC-V SBI idle drivers register their hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but both state names end in ':online'.
> This state belongs to the STARTING section, whose callbacks run with
> interrupts disabled, not to the ONLINE section.
>
> Change both suffixes to ':starting', following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Fixes: 9c6ceecb6541 ("cpuidle: psci: Support CPU hotplug for the hierarch=
ical model")
> Fixes: 6abf32f1d9c5 ("cpuidle: Add RISC-V SBI CPU idle driver")

These two drivers are maintained by different people, so it would be
good to send separate patches for them unless you want the series to
be routed together.

> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>  drivers/cpuidle/cpuidle-psci.c      | 10 +++++-----
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  2 files changed, 10 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/cpuidle/cpuidle-psci.c b/drivers/cpuidle/cpuidle-psc=
i.c
> index 3c48876aef85..fbb349a53591 100644
> --- a/drivers/cpuidle/cpuidle-psci.c
> +++ b/drivers/cpuidle/cpuidle-psci.c
> @@ -119,7 +119,7 @@ static int psci_enter_s2idle_domain_idle_state(struct=
 cpuidle_device *dev,
>         return __psci_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int psci_idle_cpuhp_up(unsigned int cpu)
> +static int psci_idle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(psci_cpuidle_data.dev);
>
> @@ -133,7 +133,7 @@ static int psci_idle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int psci_idle_cpuhp_down(unsigned int cpu)
> +static int psci_idle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(psci_cpuidle_data.dev);
>
> @@ -208,9 +208,9 @@ static void psci_idle_init_cpuhp(void)
>         int err;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/psci:online",
> -                                       psci_idle_cpuhp_up,
> -                                       psci_idle_cpuhp_down);
> +                                       "cpuidle/psci:starting",
> +                                       psci_idle_cpu_starting,
> +                                       psci_idle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
> diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidl=
e-riscv-sbi.c
> index eacffd4c02fe..94e9c54ebdd6 100644
> --- a/drivers/cpuidle/cpuidle-riscv-sbi.c
> +++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
> @@ -144,7 +144,7 @@ static int sbi_enter_s2idle_domain_idle_state(struct =
cpuidle_device *dev,
>         return __sbi_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
> +static int sbi_cpuidle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -154,7 +154,7 @@ static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int sbi_cpuidle_cpuhp_down(unsigned int cpu)
> +static int sbi_cpuidle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -175,9 +175,9 @@ static void sbi_idle_init_cpuhp(void)
>                 return;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/sbi:online",
> -                                       sbi_cpuidle_cpuhp_up,
> -                                       sbi_cpuidle_cpuhp_down);
> +                                       "cpuidle/sbi:starting",
> +                                       sbi_cpuidle_cpu_starting,
> +                                       sbi_cpuidle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
>
> --
> 2.43.0
>
