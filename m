Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A282606A325
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 16:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IxSQXawf
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id EA0FE50364
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 16:43:52 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IxSQXawf;
	dkim-atps=neutral
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 6CA374DA3B
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 16:43:47 +0000 (UTC)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f03f3631b2so16483395ad.2
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 08:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921026; x=1797525826; darn=lists.trustedfirmware.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
        b=IxSQXawfMfhWjTyJqaH00fHCN45MkO5TD3IeUC6eDmmM+5LdjJrBu2sKvmzJhFmD9i
         5JrFjIy5t8N7SXiZ7y2BkF7GsS8DlBebU3STcmB/9Def/d+mnqD16OMJl3oPMhJHoBuT
         q9gaO7PgLtbW8N7Je1w/9O1yeF+7zvQABNDQAiyOe7K0QLyiCGt+2MGYe8SAzu9H7gzQ
         j/pB7uurV+0zqXNomXs6EM/1GHtXJ12wR+uYYj3iMw1yPshy5W3Uu/Q6zordsQuWyeNO
         GXiYy8lbPN9QpEB1D7EZqFXxPEcHKkAxW1AMHzgEmGcb/Erax0pP9NyCz/co7JFDeCkg
         Kr5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921026; x=1797525826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
        b=XGD1CkmxgrDPAJZG7fxTYvuX1L34a2KEwwp9atRVtn4i2Amq/SSPYsIcc1Gwju+qgc
         +i0hEMEavHaLH9mn4o1sm7R0ogLYLcQVGPTfNCYymzi8W5URAKclgkRWZA54fVGuyCgk
         ZAkaqigMHwqRVDEi+VtSXKejyR83jflxmaEdtnBrePsoYmDJYdbxaEr+P56/di7QJqLO
         20jFsWKwF0Xn/Jv56Yg6J5MJCZ8TvkJhnNS8lCgmnCTk+5QBMbrxYIfu7gGYKRfxFZyY
         K0gCBIpGZn7Ohl9wdTJCJQz2g+DB2gfA+LeD779OGXV+GqkSL6HtCJr7U35hiYKYZ/Bp
         chOA==
X-Forwarded-Encrypted: i=1; AL+hErHt8hCizK/UUX20DPDJzIxFSeZ2L8OnYpbgMf6N+rkKAYAq/WqUYlAXOfJXaVXJKUL+1DpK7QQ=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uFsqr1qZ9bHkcuhPsi5lckyI52PssPq2ZAxpeVyNQ76z+XHIhAL
	WFBSCK8I2kVLmLtvy6jRZxLtXwTb/7R4sNCH3b1r0N/09RLnG5AwAn0ElB7GJWkhzqpMNA==
X-Gm-Gg: AZFdTZeCtSNz+tUE2mCVvmwsFQK3XdY3WQlk2M48NzuHvQmVFyKv7sSSmFwGMcqLbZk
	pvpFBzLEKok8+x6FBiyV+oBckBi08edRtNQ1vuIpPWJq5xpuSY5lcaO+Q0tvryuSJwwQmwg67E5
	lPHtHl1QsILhRne0vYGCEWx45w5R/tMtakRzejTIGZZVqC7DtcAuugSDXjjmx1Ck/wDCEPCk+Wk
	zF8SXCZ0FstWGu4vpXnhJRktyQoFcX6YZX9Ttv1tB5Lirwup7Dow+thzXeai+oqQJinZdlYZxf4
	NxwNqu6/UaSn7zBg9fsZe3qsMaEyntgxqGKIzqe9d9FmsUOo8KDsuTS1QrLpd41Y739bBySu1AG
	u4ADul6Elaobym73b1/OGUxfpKeVWenK3A6h9L1A/YN0gMdYHJQHWf/Y8AUXiIjM+LtFixzA/WQ
	1ITFkCxBNwjcR3S5PryXow6k09KqFKTZ+1h9GOIXv/9cXqesXB0j/jO01XdEhVFQT9qAPEBAyU/
	hRmZMTsEx5DyZ6+RaNZT8cNCPhYWefGd3vaNXd8kWXMVoPSwBCZhg/hiv9jqT+tMBrErF7Jiv8E
	aNZeTYmCz3WRhyrw6DUgxyxFmTwEDKnY
X-Received: by 2002:a17:902:d48f:b0:2f3:fd5a:8d3 with SMTP id d9443c01a7336-2f42c576c49mr64410805ad.67.1796921026254;
        Thu, 10 Dec 2026 08:43:46 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:92bb:9c44:398c:65a1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fc1fasm42681245ad.68.2026.12.10.08.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:43:45 -0800 (PST)
Date: Thu, 10 Dec 2026 10:43:42 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed
 firmware
Message-ID: <axrWvrAW_Gxg1t1D@p14s>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [1.00 / 15.00];
	SUSPICIOUS_RECIPS(1.50)[];
	DMARC_POLICY_ALLOW(-0.50)[linaro.org,none];
	MID_RHS_NOT_FQDN(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17];
	R_DKIM_ALLOW(-0.20)[linaro.org:s=google];
	MIME_GOOD(-0.10)[text/plain];
	BAYES_HAM(-0.00)[40.31%];
	FREEMAIL_CC(0.00)[kernel.org,gmail.com,foss.st.com,pengutronix.de,vger.kernel.org,st-md-mailman.stormreply.com,lists.infradead.org,lists.trustedfirmware.org];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[16];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[linaro.org:+];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.214.171:from];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.214.171:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 6CA374DA3B
X-Spamd-Bar: /
Message-ID-Hash: NM5EHQSPFWQUZURHGRNP5NCOZMPFWBWK
X-Message-ID-Hash: NM5EHQSPFWQUZURHGRNP5NCOZMPFWBWK
X-MailFrom: mathieu.poirier@linaro.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>, linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/NM5EHQSPFWQUZURHGRNP5NCOZMPFWBWK/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This set doesn't apply to rproc-next.


On Wed, Dec 02, 2026 at 03:48:16PM +0100, Arnaud Pouliquen wrote:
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
