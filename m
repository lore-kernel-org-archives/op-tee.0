Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E30A606A32D
	for <op-tee@archiver.kernel.org>; Fri,  4 Dec 2026 12:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=2DQFYtWz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8AEYKzj
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id EC715456EE
	for <op-tee@archiver.kernel.org>; Fri,  4 Dec 2026 12:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796388073;
	bh=qKIbRSmJmswAKdZndw46MqpeOkt9ZvW/wS9wEC6Vh44=;
	h=References:In-Reply-To:Date:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=2DQFYtWz74KASj0snmiktvjJdSK7VM8VAUFzoqGXiZmMAfSu4aGcSAw4BLNRdMGxa
	 8jPm/9S+HXwVjtDMR2/vA0W3qPcBX4Tby1v5gPTOPPlCnhhJId4UobC/YFlBbF5x4A
	 GF0xglhf6oYBiMaLd+V+ISv/UVUW0S4xzxxhTTYzYaNqTxQMRmP9XgojMUCQCfyWlR
	 5xK8sZyFBiqmlUUBVCRiy9GW/ffPasNU+rdVVkvIWtsSutDrD/nsYThP3gZ1RA8y1i
	 Z/ZnE87z+0bVJn3fglNTWmiHg9XVdbEL2M+ikdgYCCyPSSH5dWd2fHlQnF5GLrW2JV
	 b+MKLwfZcRJUA==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5E9E144E43
	for <op-tee@lists.trustedfirmware.org>; Fri,  4 Dec 2026 12:41:09 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8AEYKzj;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B73A5462D8
	for <op-tee@lists.trustedfirmware.org>; Fri,  4 Dec 2026 12:41:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920031F00A1A
	for <op-tee@lists.trustedfirmware.org>; Fri,  4 Dec 2026 12:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388068;
	bh=5MfehjmdMvEVtctrRL/CR5+rel/vJQxQpe/RfvLLAJM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=a8AEYKzjA6l2UQS6IF4O1qQsI7pt8tfTmZrfOhI2cgtYlWnPJRJb5GjkTbgL5cZPE
	 vHmB9+pURkJG7WcqvxYNjX9c7JP8VFS8VQM+wMEYjbPJ4cQRBZj+ARJgCdknL3sZNC
	 tnqYXAWkx+nA4eIIsJFAaX7VYzNbNCynnCx35tjLx8GG2EjPj9AoKazSaUh0rxNtLH
	 fRLy4xcu9OSBssDMaZUHpzpU4Cl03dMvGOdvQeVOKHpHiEYLOeyyaOFRmbxI/UPcd3
	 X3cChoyt1cDMg6AO39C+fzw/5T0Qi9DigtSEq20mOkSR7Db8et1lDJzsSeGW3mW2ed
	 uMxvp3qPIF6GA==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c08539c827so763781e87.2
        for <op-tee@lists.trustedfirmware.org>; Fri, 04 Dec 2026 04:41:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWfvQXMDg4rCKXFsFEU/ADo+I3591VVF0vzdxwP9AqDlZSuyj0KuY8nOSu5B08+d/XqeDDelc=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z+8wBu2clzWkRkQ/25tg1NzEPT/NKhirgFKWddBukIngeyBxnIa
	iUwS7SvrFdvVb9dC/efeL/nHl4OVbWJdgIvDvOop9H3z5AQWZcyE1M/j+svh1VQkJwDswCl3AgD
	ej5wxU762MakFyoOxnkUUACbBVLx4d/k=
X-Received: by 2002:a05:6512:3d0d:b0:5c0:3996:4cef with SMTP id
 2adb3069b0e04-5c38615b2c6mr481253e87.19.1796388066847; Fri, 04 Dec 2026
 04:41:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu> <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
Date: Fri, 4 Dec 2026 13:40:54 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
X-Gm-Features: Aa3M54pgWOtQQ21c-GgqHLx8BNK6iSc_JwycCWEEaT_jh45R3qjBln2cKvpTcAg
Message-ID: <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
Subject: Re: [PATCH 10/14] powercap/dtpm_cpu, hotplug: Update name & callback
 to match the hotplug state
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
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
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
X-Rspamd-Queue-Id: 5E9E144E43
X-Spamd-Bar: ------
Message-ID-Hash: CO3BQKVLBG4A7N23IJB447JVSZXXDRG7
X-Message-ID-Hash: CO3BQKVLBG4A7N23IJB447JVSZXXDRG7
X-MailFrom: rafael@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, Lor
 enzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Etienne Carriere <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arn
 aldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.m
 icrosoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/CO3BQKVLBG4A7N23IJB447JVSZXXDRG7/>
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

On Thu, Dec 3, 2026 at 8:20=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The powercap dtpm_cpu driver registers a CPU hotplug teardown callback
> at CPUHP_AP_DTPM_CPU_DEAD, but names the state "dtpm_cpu:offline". This
> is misleading because the 'offline' suffix denotes the (teardown-only
> state within the) ONLINE section, and not the PREPARE section where this
> callback actually runs.
>
> Rename it to "dtpm_cpu:dead", following the naming convention documented
> in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug teardown callback to match the
> state that it is associated with.
>
> No functional change intended,

So Fixes: is not applicable AFAICS.

> except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Fixes: 4570ddda4338 ("powercap/drivers/dtpm: Encapsulate even more the co=
de")
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>  drivers/powercap/dtpm_cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/powercap/dtpm_cpu.c b/drivers/powercap/dtpm_cpu.c
> index 21355db6419d..39dd07bf0380 100644
> --- a/drivers/powercap/dtpm_cpu.c
> +++ b/drivers/powercap/dtpm_cpu.c
> @@ -167,7 +167,7 @@ static struct dtpm_ops dtpm_ops =3D {
>         .release         =3D pd_release,
>  };
>
> -static int cpuhp_dtpm_cpu_offline(unsigned int cpu)
> +static int cpuhp_dtpm_cpu_dead(unsigned int cpu)
>  {
>         struct dtpm_cpu *dtpm_cpu;
>
> @@ -292,8 +292,8 @@ static int dtpm_cpu_init(void)
>          * callbacks at different moments when the CPU online mask is
>          * consistent with the power numbers we want to update.
>          */
> -       ret =3D cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:offli=
ne",
> -                               NULL, cpuhp_dtpm_cpu_offline);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:dead"=
,
> +                               NULL, cpuhp_dtpm_cpu_dead);
>         if (ret < 0)
>                 return ret;
>
>
> --
> 2.43.0
>
