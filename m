Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF0F606A32D
	for <op-tee@archiver.kernel.org>; Wed,  9 Dec 2026 13:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=qnxZ5zq+
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id D39E65035F
	for <op-tee@archiver.kernel.org>; Wed,  9 Dec 2026 13:59:11 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=qnxZ5zq+;
	dkim-atps=neutral
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5FC5D44F95
	for <op-tee@lists.trustedfirmware.org>; Wed,  9 Dec 2026 12:03:17 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so952950a12.0
        for <op-tee@lists.trustedfirmware.org>; Wed, 09 Dec 2026 04:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=R3tNo0k3tdqwBzdv8vx+2W8+BLDUhaUdwE8o4MbjLqkt1/80Jxka3Dk+1Y5zuQq5Xy
         OR22SVY1tX6FyFRw0wNbE3Y8JUk645+xiiDY2ZPUHlwAk824S2zt4394PYdBKj4/q3/X
         WhFHvM/dfFDmMenTvB06Hq4r8W3P8e0GGQf7vaONfm8cqpdAGDfeNNch0ogmvxIwd1Wj
         KFg3+JGsArdTHDwKcSgjHk+avUF1I3d6d3URJ3R2CVtATvgxU9lflsoKZ2dqfSIthk7R
         y4U+hd7xvckkVXQLLl0HisKyd4zxsbYNoV+wY0TdsXLCydh1xQLkdn+zVihklGQNQQCc
         gG7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=GLw79p7H1qnoupzDvbcsq6xB8qgtmI3j/SkHd/Vp/Vw=;
        b=pbrJT5tgfTNqC9dz4SsHX9w4deYlT/Gsv3JOAYG42w1HB4VWlXXNvUFHIZDL+urmSU
         a3iZFvr0uH2rGf+uYVNapuBoYskrrgKjug99tBYSCWpb/NiD5k256Er6yE7EFkuyzDO3
         c3hMSV+XIxDx3KEaibs3Mga2yoXEpQyu2k3pvERQZjhQ02I4ODid+R0n8/Rvb3yg/CL7
         Gz2eDgrLNc+7mohkOKYhl93zrUNPPwGhC4eotP9HsVnXn1Qh68KRrXXVMVgiFGxl3/o4
         3nAYWtzGl94Jkw1sOaF2Zl2CV94ItjfB0yIUaeZiN5j+34W3k9wwZ6B9Qgi/v9IbzDhp
         Vc+A==;
        darn=lists.trustedfirmware.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=qnxZ5zq+gX8MrxNxkp+Qq8LOS9Dn8226zCyWtnKtsQnfAhinnAp/6rWLncKIzt/Vcj
         siduAVlPIRODwEPhtptB4HMo/aroj6wat0G8P/fMFaOssEIGiVmfSeVD8KRprapg17fW
         rlsYco4QJUakaUw+MbM+QISA1TugCj77kqNzSqj2eDkcmp+DqeDcqTwP/L9Q23kwB8XN
         88O3fo9v1bPDVZdvC1Eg54VUkLCAC1clJ+u5e6L+DRediuW3IEzV+wTDcsIvjqsJB6Ye
         38ih23H3jrtwkAPecCrlSo3/EJ5ewHukqwRxvxGP8tpj9Kcdj46jgVoET6avRR6SDd7i
         aOfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=BE42DmbL1vseoo1nwspZui6o7yuKAWz81cX0QF8dDZFwGsOZJ+U08v5KAWnhIXRHUu
         aoyk66BQArbFUoRn2JT43otxdPYERbLDRHz3PgRw2RZS0KKtr/rcJn2zo126uU6tsN3s
         84gv3piH6D1Ntr80aC5eWkcD7L6O4vsq2ZUB82kcig0MEgfbTcijiRV8Jx03YbodijCb
         VQVZDebMJ3QBy9LTwTDLDkkbjwYZ4JOPnq4rkxDbQS7RZaiIW0QFt7B2pJu4yB6hEQBR
         3EpL3PIQq3nH/OobMQcZwpRjc1iU6e7hDcWHY9tlSpE1nn4wTq8jKzpQQTDiKKsp5eHY
         gLZQ==
X-Forwarded-Encrypted: i=1; AL+hErFhi2BYXthMVrfolVcPHzx9EG2a4OIMeA+bg3q3iULL3Oy6c48xnCTcZNPRrq9TS/A1LFabJUg=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uGNDsgeVcyTicI+pZ9rctPCex3pPYrf8Q48h+WAYE5amL/8ta/t
	xUKuISGoDFQxWT7S+Lvb8CfZkVsMsDv0U2klMzwMjD5croC5wFFvmeYUXlNN9kkq7t8rY2MclQ0
	CbPDON2bzSyI8I9lwTIfOrtUcZVIJAOCjgcaJxcvjpg==
X-Gm-Gg: AZFdTZd2e4oETzZ+RS+Jt5+GoQNo1VRRAqKcUKoILUHOitSn6Ua1xEFVYhJbLoYpPwR
	8WnuXwrJL4gqGjcJhsYwjoP0ye8OZCNSvypAFQZ4IqwKWbAuCCYHVs0UvwjQQ4TUdb6K8sYv/FT
	TFPX1xQVgNg25ZW+a1FIia0doTDwqm/l9JcuKmJcOnDodBluH2eOxdNZurIXynsFV2gFKba9rFV
	BfT6ZONdLTIDZGHdOy9GYlqW9ZJsoT3mg5BqWqKz9tnF3UsJkdmRE4PEbX+UoFUcIeMcYeOsW2u
	JvAdwCwkjo1g0gSlczkhrTdabH4vj6Xhzxq0kY9mKIFo2Fvtwpq6zSygeClFFlxYDYYftbb+FkP
	Ufqw/Mici5wNy140pRoQ5xnQLZN9KAEXkRcbehNTTgkmXqc0Y8Oh+w9ZJTZV2o91/3Ovqnvb/wK
	vSTv/8GWopgwywEOuSvRgkKPkhSYRIT3EQ90jeo22WlNEp4Iov0pEp2pyOgaU35gf38k7QovKKN
	2UJsVY=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.80 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	R_DKIM_ALLOW(-0.20)[brainfault.org:s=google];
	MIME_GOOD(-0.10)[text/plain];
	NEURAL_HAM(-0.00)[-1.000];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.208.45:from];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_ONE(0.00)[1];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	R_SPF_NA(0.00)[no SPF record];
	DMARC_NA(0.00)[brainfault.org];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.208.45:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,amd.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,bootlin.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,rivosinc.com,linaro.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com,vger.kernel.org,lists.infradead.org,st-md-mailman.stormreply.com,lists.linaro.org,lists.trustedfirmware.org,linux.microsoft.com];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[77];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	ALIAS_RESOLVED(0.00)[];
	DKIM_TRACE(0.00)[brainfault.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 5FC5D44F95
X-Spamd-Bar: --
X-MailFrom: anup@brainfault.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: BGZKFYZAQTBIQDZL4FE7NXMWBVRYU3R2
X-Message-ID-Hash: BGZKFYZAQTBIQDZL4FE7NXMWBVRYU3R2
X-Mailman-Approved-At: Wed, 09 Dec 2026 13:59:07 +0000
CC: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wyso
 cki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@in
 tel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/BGZKFYZAQTBIQDZL4FE7NXMWBVRYU3R2/>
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

On Tue, Dec 8, 2026 at 2:00=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kernel/cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
> index af84b97af3a1..2eb4bd346f30 100644
> --- a/arch/riscv/kernel/cpu.c
> +++ b/arch/riscv/kernel/cpu.c
> @@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id=
)
>  }
>  EXPORT_SYMBOL(riscv_cached_mimpid);
>
> -static int riscv_cpuinfo_starting(unsigned int cpu)
> +static int riscv_cpuinfo_cpu_online(unsigned int cpu)
>  {
>         struct riscv_cpuinfo *ci =3D this_cpu_ptr(&riscv_cpuinfo);
>
> @@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
>  {
>         int ret;
>
> -       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:sta=
rting",
> -                               riscv_cpuinfo_starting, NULL);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:onl=
ine",
> +                               riscv_cpuinfo_cpu_online, NULL);
>         if (ret < 0) {
>                 pr_err("cpuinfo: failed to register hotplug callbacks.\n"=
);
>                 return ret;
>
> --
> 2.43.0
>
>
