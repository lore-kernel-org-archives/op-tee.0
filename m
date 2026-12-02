Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A5B606A31A
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 15:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TmsqBLo8
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 196734550E
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 15:23:49 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TmsqBLo8;
	dkim-atps=neutral
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 809D244F32
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 15:23:44 +0000 (UTC)
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b503e2a87bso140689477b3.3
        for <op-tee@lists.trustedfirmware.org>; Wed, 02 Dec 2026 07:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796225024; cv=none;
        d=google.com; s=arc-20260327;
        b=MgbhKNK2jmnaQF6KVnQenqJqcImPy2cN8bIavpKjk+DodopXjclf5zht1AL+TI+yLQ
         MeUnZuL3n0c3baipdSi2Osb4FLUpcUMff7/6yR6usae64uAtTUMLtUxI4cN2BaD5n/+6
         LYAHFbKjMbo/V2GTcmPCAH2UofF6z1VkfgRp2UUN46P8Z+g8kRdw6Tf4HbNaQxPBbGFy
         de+3oh4OwJnC+dQKwTITinpCsxbyIgK0b1PO745SNOcdf/wtUe2MT2mxczOkmAkH1TnO
         AJqhBRgKU1P/2ANomFLvKA9cJSJTWT9RZOqW+wYy859hE9CbgnD+DwvTxnb2Bg5dVsQe
         ofHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        fh=1ynCszA0QpxDRbNVBrm0Vldq6B1uln3Sjb+t9mrfxPI=;
        b=j7RjvAJP1DmZ6bdEMLr9OD3WYGrpecuB61uO30AfSNVt/iDBhltRntVORTd5M+oFqe
         4id1RTo+yoMErTZtVI/TJCpZpDY44dZTVdiTBjzmIWxBlUquQX64H0VOkuCUKu6V7UA0
         UplbVph14w6JN2UCEt4fQz+e3aNJFbCuZDMZs+TeQK8eNsmjKKz7DZ6ZT/HHh6//h2Tm
         kUmlavgiYk9CmhXjpIjzyxHOkDmnse8XlMdWR5g+SHhiX+zJqmWvkze0xBmsMAM4rlJg
         nqWPjZ0y3WXFfi9H1rqmvB1+Mu12nVEPjMJ3fDDfdakG0Tz4OtqSqIflHEx39P+w1DfM
         9ryQ==;
        darn=lists.trustedfirmware.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796225024; x=1796829824; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        b=TmsqBLo8D5SuRpUqmssstZYbSBtBVUC+Uvw6/N/hqxzWxma97vdOk59CZ3kZwDtN0h
         4fq136XQES1XTlnpV4X308HD6uoUH20CBS0CVVpJuAFfDqrCTsiLVzqYknZFb7QPLKbn
         qQEsYmG0/g3zwvsT23A1P2PcolASBlA/Bdj+jaiYeK1Cxcn9Da+IwTz43q3xvjp7xOUQ
         zwmlqY2GCZm2pxInw732GheIfAZeaC2v72H0KqB5VkRPS5lFPKb3lKcxWYloeHJsM3WY
         BAQw+fpKs8yGt7xJvh5ZxSNBcQCjVOcxMUYTVDnmukkI5Zxe1uuXU3nTIj0KOndZE55N
         C2lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225024; x=1796829824;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        b=t+euXseZMZ0zhNwzA42oYW4CW1Ckkxt54CLWCGHY6S0n0R3J3Qef/lyVbtU8zLQ01Y
         XbDs77z1G9zxHvqkcMw3i1CGP3h9UZ4EP4516JkmqQLwmY7dp7wulqeIcWLUHWxQHVYc
         Xinkq4CtjhVxQjvit67+Fr/zM9jgKMDiv6tHlmTZnizWi6FHxvwbJ06p6bEyzTzGBLxM
         1r8CV1vHlIWcVHX7jA4YLTCuQrGeqQTZBQwvvwEVFOdVCPizw4HpTrZ3sfesWxSVsxCN
         CfxcLpNeeyHd32x5Y8m8sCuIKSbg9l2VWFbRHXiTQD+0Tfqpy9DM4QmTZeVvkF4UA9TT
         Di1g==
X-Forwarded-Encrypted: i=1; AL+hErFKUl2ziOMajfo/xMeHF1zuxwm1XoR57RB6ne0wukGdXDEP7S3Wmc26EIv3fj5cjgjjaPs2VaY=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9ROBVPuS4m7FG0wJpciZS1ckgCS3j8lP7X3guN5QNV5cQl7g3v
	oNzxsXl3hYiDvz/civl0dAt3HqUFlEKwA/xcfqdJZqSPtx2Oodi0xPyPlXN9+tE5+IpNeoKV7pz
	JgB5MWOb0A0buGIEF935HfxXzq0PhJ4QRrE69+UBUYsEC
X-Gm-Gg: AZFdTZdpRua4Ub+A1PEbEI3/57mJfdJUEN0vYV7iGZdpIzPFfisEQnKFqe0bwdFnoNF
	QX1bVl/hc8WFuKd1PqMRLCjQjO+swC0sP1JdpJeyAZkrBzP6HDWw1cLma9eh358Eha/BtVCPW6z
	diyBiYWwlNhJwKMO599ryz8VlVDGr15EkuLg2VnKJFwtzjKV6OUcNJny+e0lI7aYwjP6cyfICCy
	rClG9vwt/OGBJkmmY4DW6RMjCLSSREwJYs4Q6KJCXd2mmNfrXtI+2Oko+4wpiTsfPs/9i0CNKlM
	MhKQHYObtIwa+o26cN0yZ2+zln6G+KU9HgjB4hcAfOXB+hDW5odPGsdusU2xhAhsjRwu8CWcQKS
	vFVVs+rqQ5lO0yttxFK8ifRROBjfnryqTRjmwqoGeA1+8LjMjSH3lN7R44CnYsolEu7n88dg=
X-Received: by 2002:a05:690c:6609:b0:8b0:eb93:fba1 with SMTP id
 00721157ae682-8b5204db372mr201202057b3.47.1796225023851; Wed, 02 Dec 2026
 07:23:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Wed, 2 Dec 2026 09:23:32 -0600
X-Gm-Features: Aa3M54pl5wmAzgOL2Aw901Ik0WhLj-AxywZvcpqu4ptluX4dlM58xzTdPNWHxRY
Message-ID: <CANLsYky+1ucU0yS5217hHD2Xiugjg4sc4jy=NdDsWM5fLVx73Q@mail.gmail.com>
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed firmware
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Action: no action
X-Spamd-Result: default: False [2.06 / 15.00];
	SUSPICIOUS_RECIPS(1.50)[];
	BAYES_SPAM(0.56)[75.82%];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	DKIM_TRACE(0.00)[linaro.org:+];
	FREEMAIL_CC(0.00)[kernel.org,gmail.com,foss.st.com,pengutronix.de,vger.kernel.org,st-md-mailman.stormreply.com,lists.infradead.org,lists.trustedfirmware.org];
	DMARC_POLICY_ALLOW(0.00)[linaro.org,none];
	RCVD_TLS_LAST(0.00)[];
	R_DKIM_ALLOW(0.00)[linaro.org:s=google];
	TO_DN_SOME(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[16];
	MIME_TRACE(0.00)[0:+];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.172:from];
	RCVD_COUNT_ONE(0.00)[1];
	ARC_ALLOW(0.00)[google.com:s=arc-20260327:i=1];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	ALIAS_RESOLVED(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	NEURAL_HAM(-0.00)[-0.998];
	TAGGED_RCPT(0.00)[dt];
	DWL_DNSWL_BLOCKED(0.00)[linaro.org:dkim];
	R_SPF_ALLOW(0.00)[+ip4:209.85.128.0/17];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.128.172:from];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 809D244F32
X-Spamd-Bar: ++
Message-ID-Hash: FUX2QNIUFJFW4TAQQQZ25WXFQVCLH43U
X-Message-ID-Hash: FUX2QNIUFJFW4TAQQQZ25WXFQVCLH43U
X-MailFrom: mathieu.poirier@linaro.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>, linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/FUX2QNIUFJFW4TAQQQZ25WXFQVCLH43U/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for resending that.  It is now in my queue and will get reviewed.

On Wed, 2 Dec 2026 at 08:48, Arnaud Pouliquen
<arnaud.pouliquen@foss.st.com> wrote:
>
> Main updates from version V22[1]:
> --------------------------------
>
> This version drops the devicetree node describing the OP-TEE remoteproc
> Trusted Application (remoteproc-tee.yaml and its
> "80a4c275-0a47-4905-8285-1486a9771a08" compatible). The Trusted
> Application is a firmware service, discovered on the TEE bus by its
> UUID, so it does not need to be described in the devicetree.
>
> The st,rproc-tee property now references the OP-TEE firmware node
> itself, followed by the remote processor identifier assigned by the
> secure firmware.
>
> The mode is selected per remote processor: a remote processor without
> st,rproc-tee is still controlled directly by Linux, so both modes can
> coexist on a platform with several coprocessors (stm32mp2x).
>
> As a consequence, this version:
> - drops "dt-bindings: firmware: Add TEE remoteproc service binding";
> - updates st,stm32-rproc.yaml: st,rproc-tee references the
>   linaro,optee-tz node, st,syscfg-tz is forbidden in TEE mode, and the
>   example no longer defines a firmware node;
> - updates remoteproc_tee.c: the TEE client device no longer gets a DT
>   node, and rproc_tee_register() checks that the phandle targets a
>   linaro,optee-tz node.
>
> It also addresses Sashiko review findings on v22:
> - remoteproc_tee: fix a deadlock between rproc_tee_register() and the
>   auto-boot work, make the teardown paths uninterruptible, always call
>   rproc_del() in rproc_tee_unregister(), handle the removal of the TEE
>   backend while remote processors are registered, and validate the
>   resource table address and size returned by the TEE;
> - remoteproc_tee: REMOTEPROC_TEE is now a tristate, to avoid link
>   errors when OPTEE is built as a module;
> - rproc_pa_to_va(): use a phys_addr_t offset to avoid truncation with
>   LPAE;
> - stm32_rproc: parse st,rproc-tee once, fail instead of deferring
>   forever when the OP-TEE node is disabled, and keep the original
>   remove ordering.
>
> More details are available in each patch commit message.
>
> Main updates from version V21[2]:
> --------------------------------
> This version removes the st,stm32mp1-m4-tee compatibility string,
> which no longer seems to be accepted by the Devicetree maintainers.
> As a consequence, the stm32-rproc-tee driver, introduced to simplify
> the code, is removed. The STM32 integration reuses the existing
> stm32_rproc driver implemented in V19.
>
> Main updates from version V20[3]:
> --------------------------------
> To address Rob's concern on v20 concerning resource declaration under
> the tee node, the child-parent hierarchy was replaced by a phandle.
>
> Main updates from version V19[4]:
> --------------------------------
> Introduction of a dedicated stm32_rproc_tee.c driver and of the
> remoteproc-tee.yaml and st,stm32-rproc-tee.yaml bindings (both dropped
> since).
>
> [1] https://lore.kernel.org/linux-remoteproc/20260414152904.1679724-1-arnaud.pouliquen@foss.st.com/
> [2] https://lore.kernel.org/linux-remoteproc/20260317180329.1207625-1-arnaud.pouliquen@foss.st.com/
> [3] https://lore.kernel.org/linux-remoteproc/20251217153917.3998544-1-arnaud.pouliquen@foss.st.com/
> [4] https://lore.kernel.org/linux-remoteproc/20250625094028.758016-1-arnaud.pouliquen@foss.st.com/
>
> Tested-on:
> ---------
> commit b6a9fa34ce41 ("Linux 7.4-rc4"), STM32MP157C-DK2 with an OP-TEE
> build providing the remoteproc Trusted Application.
>
> Description of the feature:
> --------------------------
> This series proposes the implementation of a remoteproc tee driver to
> communicate with a TEE trusted application responsible for authenticating
> and loading the remoteproc firmware image in an Arm secure context.
>
> 1) Principle:
>
> The remoteproc tee driver provides services to communicate with the OP-TEE
> trusted application running on the Trusted Execution Context (TEE).
> The trusted application in TEE manages the remote processor lifecycle:
>
> - authenticating and loading firmware images,
> - isolating and securing the remote processor memories,
> - supporting multi-firmware (e.g., TF-M + Zephyr on a Cortex-M33),
> - managing the start and stop of the firmware by the TEE.
>
> 2) Format of the signed image:
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/src/remoteproc_core.c#L18-L57
>
> 3) OP-TEE trusted application API:
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/include/ta_remoteproc.h
>
> 4) OP-TEE signature script
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/scripts/sign_rproc_fw.py
>
> Example of usage:
> sign_rproc_fw.py --in <fw1.elf> --in <fw2.elf> --out <signed_fw.sign> --key ${OP-TEE_PATH}/keys/default.pem
>
> 5) Impact on User space Application
>
> No sysfs impact. The user only needs to provide the signed firmware image
> instead of the ELF image.
>
> For more information about the implementation, a presentation is available here
> (note that the format of the signed image has evolved between the presentation
> and the integration in OP-TEE).
>
> https://resources.linaro.org/en/resource/6c5bGvZwUAjX56fvxthxds
>
> ---
> Arnaud Pouliquen (6):
>       dt-bindings: remoteproc: st,stm32-rproc: Add st,rproc-tee
>       remoteproc: core: Introduce rproc_pa_to_va helper
>       remoteproc: Introduce optional release_fw operation
>       remoteproc: Add TEE support
>       remoteproc: stm32: Create sub-functions to request shutdown and release
>       remoteproc: stm32: add OP-TEE backend support
>
>  .../bindings/remoteproc/st,stm32-rproc.yaml        |  50 +-
>  drivers/remoteproc/Kconfig                         |  11 +
>  drivers/remoteproc/Makefile                        |   1 +
>  drivers/remoteproc/remoteproc_core.c               |  56 ++
>  drivers/remoteproc/remoteproc_internal.h           |   6 +
>  drivers/remoteproc/remoteproc_tee.c                | 773 +++++++++++++++++++++
>  drivers/remoteproc/stm32_rproc.c                   | 252 ++++---
>  include/linux/remoteproc.h                         |   6 +
>  include/linux/remoteproc_tee.h                     |  88 +++
>  9 files changed, 1153 insertions(+), 90 deletions(-)
> ---
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> change-id: 20261202-rproc_tee_v23-b4-8e4faa0aa281
>
> Best regards,
> --
> Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>
