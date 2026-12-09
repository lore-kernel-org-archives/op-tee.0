Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B5C606A31D
	for <op-tee@archiver.kernel.org>; Wed,  9 Dec 2026 13:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=UEAEKx8/
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 4DC045035F
	for <op-tee@archiver.kernel.org>; Wed,  9 Dec 2026 13:59:42 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=UEAEKx8/;
	dkim-atps=neutral
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id D0AA644F95
	for <op-tee@lists.trustedfirmware.org>; Wed,  9 Dec 2026 12:03:40 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so621880f8f.0
        for <op-tee@lists.trustedfirmware.org>; Wed, 09 Dec 2026 04:03:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817819; cv=none;
        d=google.com; s=arc-20260327;
        b=hH2YfFlHre+xv06gTPiREP+qKCPPgXN24b1MQ+i5itP0a07ZI8FdVx95CdUuuGOJnF
         o7s0oJSLXX/lb1Gtp2170wvw87nU98aUW7MDgy1z5BDuFTie+KnospaMXLX6NSOR8ZVD
         PMMb/VPbnVCWAhSP7wfIeu74IYQ2XrLDELvKZjVRQkBKhyN0yWPdfUBkQFdXXkxD8g08
         OLSZdLV0TpsG/K5DEyG+qig/QgeNpoZmDFf+ENyl3F/3BFeVd2H6Tkj0s4pOK7Bcnb8C
         ZksfH5pkcqAG8g1Q0Av5IENSHC4Kd8uZOUbAmVIzmSYcH1fJxu3xq1WQCwqsgAFLWB7g
         xOUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        fh=1cZWvSOgk83KBp4Xz+IIdpLEKIcw0j6h5xQxfIWI+hY=;
        b=VcWvn6iCAmYxDoxgE2zYWlr/hLeFzoVoLbW+lcPLV03QEL0c9WOAqzoNQxtQVu2YSh
         Cg20vL3bYb66p4QTgI+9YeXwV/AYZGUWT/rM2Egxl4pRSTF/WI43hjlrmjUTfLNmlS7T
         s8L6gZgBqxE56B8NVmM9Gast8X8qbSi8sMCCgDP3eutOciR9s9/nP/oI/JGDZpwoLm+e
         Fro6cSPUaADp3BbeC8AaSL2uVrGMrZTrY/Rdnd0z3RDHJmSn29pZTybc7IpyUxajtpLa
         IS9f8pwqHGhVvA8YYaCvY4mzQqlSYD1kA38wDarpXaacxjl7NBrKB/zojhQpLXFiKwbj
         +ANA==;
        darn=lists.trustedfirmware.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817819; x=1797422619; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=UEAEKx8/CF1AiZ9ZxA8blMeVnbfMKJxUUUKDEdP3s8NOVHH6HghVLjirjYR/PpNt9z
         bBjyGNZAra4g75p8aNXqQp8hPFOQ4rmgP6yk5wyHceZLrsm9/4+Aj2kI4GPS+QqJDPEU
         Jtu1PKPRbw6n+C5WqN065IWMx+Qkwd9OAkORxAJrqmQ582VdNzzChuxJwR31vp+LJ09L
         MuQtU+rjIMoD7bhejY2fDydbJl4nlWN0meCVb9RqTJF8RAjGGgC0417tp+ZVjJKy///N
         ASnYEkV2NOenOk1EV1xlEp7mHgBzkYJ8mmwrq5LEkwxwd1zfOB3ETimOMg1YoLvjqwnR
         NS9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=hop3d1mzTx7cdFk8pVR+VjVIOXpqBp+gXRXk/9OzObq4dXReDpgvRUllcB8XYsSPaP
         iQ8Sv86AoN9CwbEiINKrwUa1og49kJHL6apOjLbQwCbT19XS5JQlRolgU0DF9HupQPL8
         nTtr6BzX7damrRnfugjJgDVArgCZD+H3REpaJIExK0QjjvhRxCyhqM3So8W2sRhI/jzb
         O11Lz6xtynhT2X1npuUIO2VvxRGrdFR9Ojq2W/x9L3BUNtExutnx/m50t5Y7wLVN+rcN
         ZIv7J1QU9rOw6ZEtXB2gnrrRI9uFTH24Hxa3LEPXzp8/I7n8MyFdGmYeifMqlNZE+10r
         zLSA==
X-Forwarded-Encrypted: i=1; AL+hErE2kBtr6AF0Yxu6S6XSeGN2oRC1+XLTyj11E0TNFFy6kXFi1s5x/biSXkZEjEZaTEsXQjFL8ks=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uGsdYYuSDwVo1yPihneFdiYZ5D4WpJSBkNFjKD7BNxj71C9RTjS
	96py0njonMnxY0a5VutVbpcTLoCntHGp6N4++4eDS3bhr194OXI8LnF2cePJIyY7NOLiXKxaDtF
	BMBc/+invrgrWKqVmc4GNv30cRePFPovxRP87wR8VUQ==
X-Gm-Gg: AZFdTZfNUF7iESuN/rMv31FQygWjfk/5iyT5UWZIihdqabYoIU1oxO7m2/aSqr7iuSt
	Kk6x9UPwL+VUSBotSlpAAjumhNaHHNRIpL+5RJQYcH34ZAesYd6eLVWpqQIdjouRqZnCtPoSnJ/
	euSVCHd9eYbsJKllunmaooXJer0RjRM8eRef7goEhLJM9Oy8k05JkH+bsbDmNqmlre0lMqbknUa
	t2nWAYPrHVdOWl1KXgM8PdAnyDKcoWMGXg+KMxXszB4/r+33te3dCV/WWtJ3+KeC7Vi05TdDjZh
	yaZUAOfCAvPavhmUNggikTnhXqkHbKk+3fQNmLj0ysFdZgKoM7gNA0rJjY0p6c56qbJJEEMMiz2
	EgK5d19sAUZgNndnHdAqcX59jaxOGC4RGFpHr2xghYtZ24KQfRuvqY11CMlgsrGHVu4pvH5v1KP
	QeokD76t9YEnbWxM2jHnmiIWooFFK/O0x6g+P6A/iehNgK6fxeLGpYaUBr
X-Received: by 2002:a05:6000:112:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4e04a07f9d1mr3543544f8f.36.1796817819147; Wed, 09 Dec 2026
 04:03:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:23 +0530
X-Gm-Features: Aa3M54pYACqgr4Q0aqZbWTnTvLCmz2_0oVW4lYPqd6qtv7J5Vp-Hun36hjJZTXk
Message-ID: <CAAhSdy1g+BF4Dt57RR5kPd6CTwJD1p9QCC1eVQ+xEcnGGyPgXg@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] cpuidle/riscv, cpu/hotplug: Update name &
 callbacks to match their hotplug states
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
	NEURAL_HAM(-0.00)[-0.999];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.221.44:from];
	R_SPF_NA(0.00)[no SPF record];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,amd.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,bootlin.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,rivosinc.com,linaro.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com,vger.kernel.org,lists.infradead.org,st-md-mailman.stormreply.com,lists.linaro.org,lists.trustedfirmware.org,linux.microsoft.com];
	DMARC_NA(0.00)[brainfault.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	DNSWL_BLOCKED(0.00)[209.85.221.44:from];
	RCPT_COUNT_GT_50(0.00)[77];
	DKIM_TRACE(0.00)[brainfault.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: D0AA644F95
X-Spamd-Bar: --
X-MailFrom: anup@brainfault.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: QO64VOXUUTWTQDJUGWEAEVE4GVSJXT5T
X-Message-ID-Hash: QO64VOXUUTWTQDJUGWEAEVE4GVSJXT5T
X-Mailman-Approved-At: Wed, 09 Dec 2026 13:59:07 +0000
CC: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wyso
 cki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@in
 tel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/QO64VOXUUTWTQDJUGWEAEVE4GVSJXT5T/>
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

On Tue, Dec 8, 2026 at 2:01=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The RISC-V SBI idle driver registers its hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but its state name ends in ':online'. This is
> misleading because this state belongs to the STARTING section, whose
> callbacks run with interrupts disabled, and not to the ONLINE section.
>
> Change the suffix to ':starting', following the naming convention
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
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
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
