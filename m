Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733F6606A322
	for <op-tee@archiver.kernel.org>; Tue, 15 Dec 2026 15:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=THSCMLjU
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id C82325037A
	for <op-tee@archiver.kernel.org>; Tue, 15 Dec 2026 15:41:42 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=THSCMLjU;
	dkim-atps=neutral
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5880844F1D
	for <op-tee@lists.trustedfirmware.org>; Tue, 15 Dec 2026 15:41:36 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so6489235e9.3
        for <op-tee@lists.trustedfirmware.org>; Tue, 15 Dec 2026 07:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349295; x=1797954095; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr1t+pFcYsvwNlgIvSE8RM6hSwBBfwFZ7kQFrOQlMHk=;
        b=THSCMLjUgKuAC8tc2Hkv2F5tEYMLZj0weAYGFMuXj67J00PgylPH67iclyBzgvG0je
         8034nt6CBP3rHl2rB/nHUSpgqH/PC9vajm/2m0c/bX+12PsD7rjb7tW4ZCVBYw4ITKdD
         Z2vPxta+1LkT+NYUAsntZX/HgraLDJlfA9NHg1gCmwzEp4PSETAReCGvrQVFJseiMa5M
         sMDF4C6zQnMfokKUdkmt6Afs5RglEw1N4/Ib72wllJ7E4dPlwMHWq2+DNROHA/ZpbpXn
         9u3brlklEEidQD34K807c+3RHxDf+zDvwlq3GDvItPUxqd7IhKD6UA7rRTHYt3NQnjAE
         0Hiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349295; x=1797954095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wr1t+pFcYsvwNlgIvSE8RM6hSwBBfwFZ7kQFrOQlMHk=;
        b=YSB1Kg+aOat/MEOAL5jbYxyQG0eOSF2R1K42M0tC6PX2I9T0yzxKzO33sflV9TKIVz
         G3907n0rqLLV58Yl6MamhhaSiahVy07vmVuzHN4qT3VO2y+CoHG2in5k+r5uadzPSDH0
         HZWMIvb5fhTOE3Kz7RyJuSRqAvphQgF+9u8wLIM4pjgPWbg7QK2qrSTdfT2r774WTnxb
         J9pA0BaAQPb5FwSUErUiy53Cc1Wz39AN54rY3XB79KAdj8GLK+4sfdhbSPmPc7X8cBpr
         AHWp2M0nvd/Ta/yM2C9GDkq+gZHp4KMQlTX1Q+mTR1srfKz8zAnLGUVQj/MC8+dKBJbB
         gahw==
X-Forwarded-Encrypted: i=1; AL+hErEafClAU+7DssIxHhXSJlrs3vw57DcPjoDflxivzZHDDlcOjYcq+cRc7J5bQ/o5cNAnFV7kpv0=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uG8vOKdWCH8FLN33TyTaM1mwNCrpG9/8b4WhSKdGJgwxa9bXfT2
	Yf00dp3izz+2t/1DO6UJqt5ty35swdhY2vr4IPnkUfC02XwBUQ91xzazjG24ilIWZai98g==
X-Gm-Gg: AZFdTZdZ8I1E6Xj4ZpQMPWq3+jx8CYtOxwHIKJNmn9asqZjepMplh+Ml5TrFY0cjkMt
	FcezbzedTJ/pJvxMQGnGo47aAxUrc69J5s+UGBSeGemT3pEKP4HaKRITwjgzs9rYfbCS76H077V
	gff8btahZK8qoK7Mam6XRX9m0v7iV93iaYPPEfyLQxHd109WVmmaqj7hxFIDHCCq5sgH+FgGGIM
	wJ5DBqb7vu3Xg91WHWQnGrk+iC6ibq00lSL2hW8kD4Qyd8xP6OLhua0pCLHLJ27L/tmRmP7mhY+
	Ib0HfBLtWEQCtE6XpJNu6nM0R/NNnpta3oku6R/X5efEM7mu+TxgHBwhVXFvSNJgqX9dSQ/gol2
	RElcIHScQ3dX9qO7ow5eMtZ2a50zAzTWeTA3BUtXPIjrByJAaE5wtjyZRoMTQOi6Lr77pK3gO2t
	QbqwBdBXtVa65nF4QJCeZ68HHSspIaiTcBxdSaTgWe1ZS1VOraxmHfIIjF9MHLMzEy33DLYtR1s
	qKO/8y8EdbXdmOBYmVlPp3P5NYWiBZDMhOdM7AkM5YH9/ZULTMnOOBaAoVHUS2IdOVP77mQYBV9
	XHAn86cdB6BKj6aC9H2okty4DQXDxf3dTg==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr173581105e9.11.1797349295266;
        Tue, 15 Dec 2026 07:41:35 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm82313375e9.6.2026.12.15.07.41.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:41:34 -0800 (PST)
Message-ID: <be11a1cb-f2c0-40e6-a339-270c25195292@linaro.org>
Date: Tue, 15 Dec 2026 15:41:32 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/15] coresight, cpu/hotplug: Update name & callbacks
 to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>,
 Leo Yan <leo.yan@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Mike Leach <mike.leach@arm.com>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-8-c358f263e6de@csail.mit.edu>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-8-c358f263e6de@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DMARC_POLICY_ALLOW(-0.50)[linaro.org,none];
	R_DKIM_ALLOW(-0.20)[linaro.org:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17];
	MIME_GOOD(-0.10)[text/plain];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	DKIM_TRACE(0.00)[linaro.org:+];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,lists.infradead.org,rivosinc.com,st-md-mailman.stormreply.com,lists.linaro.org,lists.trustedfirmware.org,linux.microsoft.com,gmail.com,amd.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,bootlin.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,brainfault.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.128.51:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[77];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[linaro.org:dkim];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.51:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 5880844F1D
X-Spamd-Bar: --
Message-ID-Hash: OBOEW64CU5KAYOAFE4TDKJY6QEKG5ZBG
X-Message-ID-Hash: OBOEW64CU5KAYOAFE4TDKJY6QEKG5ZBG
X-MailFrom: james.clark@linaro.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>, Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Anup P
 atel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <luka
 sz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/OBOEW64CU5KAYOAFE4TDKJY6QEKG5ZBG/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 08/12/2026 08:17, Srivatsa S. Bhat (Microsoft) wrote:
> CPUHP_AP_ARM_CORESIGHT_ONLINE belongs to the ONLINE section, but the
> CoreSight state is named "arm/coresight-core:dying". This is misleading
> because the 'dying' suffix denotes the teardown-only states in the
> earlier, interrupts-disabled STARTING section, and not the ONLINE
> section.
> 
> Rename it to "arm/coresight-core:offline" (since it only registers a
> teardown callback), following the naming convention documented in
> Documentation/core-api/cpu_hotplug.rst.
> 
> Also, rename the registered CPU hotplug teardown callback to match the
> state that it is associated with.
> 
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
> 
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>   drivers/hwtracing/coresight/coresight-core.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
> index d2f9c1fb77d9..cfddf21e29d8 100644
> --- a/drivers/hwtracing/coresight/coresight-core.c
> +++ b/drivers/hwtracing/coresight/coresight-core.c
> @@ -2014,7 +2014,7 @@ static struct notifier_block coresight_cpu_pm_nb = {
>   	.notifier_call = coresight_cpu_pm_notify,
>   };
>   
> -static int coresight_dying_cpu(unsigned int cpu)
> +static int coresight_cpu_offline(unsigned int cpu)
>   {
>   	struct coresight_path *path;
>   
> @@ -2039,8 +2039,8 @@ static int __init coresight_pm_setup(void)
>   		return ret;
>   
>   	ret = cpuhp_setup_state_nocalls(CPUHP_AP_ARM_CORESIGHT_ONLINE,
> -					"arm/coresight-core:dying",
> -					NULL, coresight_dying_cpu);
> +					"arm/coresight-core:offline",
> +					NULL, coresight_cpu_offline);
>   	if (ret)
>   		cpu_pm_unregister_notifier(&coresight_cpu_pm_nb);
>   
> 

Reviewed-by: James Clark <james.clark@linaro.org>

