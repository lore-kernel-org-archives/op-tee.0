Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6382C606A339
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 21:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=Z5RWSBuo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcORtG59
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id A902A5035E
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 21:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797976008;
	bh=ljVMuYabRFlDKINdiltQvufqugf6WDvkoq/qY4yDIB0=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=Z5RWSBuoTrSXZuHMk3Y7BJYGwFT6uL03GhGMj+odteSGuhoUbxVE4ekDhO5FUYUA2
	 NY4yTsHvCC4hVYraygilNQtLQWI2TKQ+lBS7QOmoX3TrcfxXEL4JqB/LsZz4OwYylY
	 +/N7l9e7gP0hN6yPx1pH4dcIxzqU9e+7+cBQf7RtiPy2NLW8LmTUeM4iKIWsLriyPm
	 JFL7Tn1RpQScWXk7qAVuCyCqy7eZW4rbF9yLy2vyq7KXC8SyRdDkcPHiuV9TLn8B0U
	 upaMUJLrz3X5Nh8BxEll2nhlkwYGV1iwPP2F2tBL74fazLbXOhF08pfAIaKnXW3NoT
	 iUE/0X00pOe1g==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 6E4F744F7D
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 21:46:43 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcORtG59;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A849843A5D;
	Tue, 22 Dec 2026 21:46:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01491F000D9;
	Tue, 22 Dec 2026 21:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976002;
	bh=L1O+YcUKdqBtb96/IZKcc29r04bSKwZbCrDPiez79+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RcORtG59ZhnkGkt8TB70nlU3hwcetQ+0TyxAz9D7nnS8vHoWKeja80UBvWKHZIyGx
	 oGkueBoC0i1rO7xqYJJuvUrpijfIZN7MAo+4x4NBSsFquoALcuyxFm+vQasekRZtUL
	 otVgevvfBISNoC9mqGgmjS5WGeq58vNV68DNfU99GEIqfS4SmU80SxAlcbiIvL8G6P
	 df3JWDmp2t/AB2z2tIjh8w0lsAx1t289Bp5MaBEpAtJNifxeylH1gpFSxfOu/TClsV
	 vDmoV5kA8GVSgbgISCUMMtMorFI+FG4p+Z1fYtk8vxA/HP65x9RwgFyBBEZJlpwu0r
	 0RP4+KPFZyDFg==
Date: Tue, 22 Dec 2026 21:46:40 +0000
To: Harshal Dev <harshal.dev@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/3] Add support for a TEE agnostic Inline Crypto
 Engine service
Message-ID: <20261222214640.GD1103432@google.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-8.00 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[15];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[172.234.252.31:from];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	NEURAL_HAM(-0.00)[-0.995];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 6E4F744F7D
X-Spamd-Bar: -------
Message-ID-Hash: G777BH3SZYHFO7F32RGLK2PMKPZDJLNX
X-Message-ID-Hash: G777BH3SZYHFO7F32RGLK2PMKPZDJLNX
X-MailFrom: ebiggers@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, Neeraj Soni <neeraj.soni@oss.qualcomm.com>, Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, Sumit Garg <sumit.garg@oss.qualcomm.com>, Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>, Jens Wiklander <jens.wiklander@oss.qualcomm.com>, Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/G777BH3SZYHFO7F32RGLK2PMKPZDJLNX/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Eric Biggers via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Eric Biggers <ebiggers@kernel.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:07:42PM +0530, Harshal Dev wrote:
> Qualcomm platforms such as the IQ-9075 EVK now boot with both Qualcomm Trusted
> Execution Environment (QTEE) and OP-TEE [1]. However, the Qualcomm Inline
> Crypto Engine (ICE) driver currently only makes SCM calls into QTEE. With the
> arrival of ICE support on OPTEE [2,3] for Qualcomm platforms, there is a need
> for TrustZone (TZ) agnostic APIs which re-direct the call to the correct TZ at
> runtime to request programming of the secure interfaces on the ICE hardware
> block.
>     
> This patch series adds such TZ agnostic APIs to the ICE driver for requesting
> secure services from either QTEE or OP-TEE depending on whether an SCM driver
> back-end or a TEE client driver back-end is available at runtime.
> 
> The ICE driver is an independent platform driver which polls on the
> availability of a TEE interface (SCM driver) before checking if the ICE secure
> service is supported by QTEE by querying qcom_scm_is_available(). The TEE
> subsystem currently does not provide any equivalent function for querying the
> availability of a TEE interface, i.e. whether QCOMTEE or OPTEE have probed.
> Thus, this series also adds support for a tee_find_device() function to the TEE
> subsystem to enable drivers such as ICE to query the availability of a particular
> TEE interface. Without the introduction of tee_find_device() the ICE driver
> would indefinitely defer probe until the OPTEE ICE Pseudo TA becomes available
> on the TEE bus implying that for OPTEE builds without the ICE PTA enabled, the
> dependent UFS/SDHC storage driver will fail to come online.
> 
> The TEE bus based client driver for ICE introduced in this series has an ABI
> with OP-TEE that is 1-1 identical with the SCM driver's ICE ABI with QTEE.
> This is because both TEEs implement logically similar drivers with the exception
> that OP-TEE currently does not have Hardware Key Manager v2 support and so the
> inline encryption functionality with OP-TEE is currently limited to Qualcomm
> platforms with only Hardware Key Manager v1.
> 
> Validation:
> This series has been validated by attempting file system encryption via the
> fscrypt tool on LeMans IQ-9075 EVK device which boots with OP-TEE and Kodiak
> Rb3Gen2 device which boots with QTEE.
> 
> Merge Strategy:
> All patches in this series except one touch Qualcomm firmware and soc drivers.
> Hence, it should go via the QCOM-SoC tree. Request the TEE subsystem maintainers
> to provide an Acknowledgement for this.
> 
> [1] https://ldts.github.io/qcom-buildroot/index.html
> [2] https://github.com/OP-TEE/optee_os/pull/7906 (In review)
> [3] https://github.com/OP-TEE/optee_os/pull/8137 (Draft, depends on PR#7906)
> 
> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
> ---
> Changes in v3:
> - Removed circular dependency between ICE and ICE_TEE_SERVICE driver by
>   directly exporting the required functions from ICE_TEE_SERVICE.
> - Dropped patches 2 and 6 which introduced function pointer registration
>   to qcom_scm and created circular dependency.
> - Removed module_platform_driver() from qcom_ice_tee.c to avoid breaking
>   modular builds.
> - Fixed qcom_ice_tz_is_available() to use || instead of & which could have
>   broken ICE on platforms with QTEE.
> - Moved away from registering "optee" device on the platform bus via a
>   tee_platform_device_register() API since it wasn't an acceptable
>   abstraction and wasn't compatible with FF-A ABI.
> - Introduced tee_find_device() function to the TEE subsystem to query the
>   availability of a particular TEE back-end device.
> - Updated qcom_ice_tee_wrapped_key_call() to avoid repeated tee_shm_va()
>   calls and double clearing of out_buf.
> - Link to v2: https://lore.kernel.org/r/20261111-ice-migrate-tee-svc-v2-0-29d19f6c92ab@oss.qualcomm.com
> 
> Changes in v2:
> - Merged the furnctionality of the middleware ICE service into the ICE
>   driver as requested by Eric.
> - Introduced tee_platform_device_register() to fix the issue of indefinite
>   probe defer in the ICE driver when ICE PTA is not enabled in OPTEE as
>   pointed out by Eric.
> - Fixed type "Psuedo" in ICE TEE back-end commit.
> - Fixed space based indentation with tab in ICE back-end Kconfig.
> - Ensure tee_shm_get_va() failure is checked and ERR_PTR() returned.
> - Validate out_shm size everywhere in qcom_ice_tee.c
> - Zero the memory holding the key when TEE invoke call fails.
> - Check failure from qcom_ice_tz_ops_register() during probe.
> - Cross-check out_size and lt_key_size in qcom_ice_tee_generate_key().
> - Always return 0 when qcom_ice_tee_probe() is success.
> - Did not collect tags from Abel since significant rework undertaken.
> - Link to v1: https://lore.kernel.org/r/20261021-ice-migrate-tee-svc-v1-0-b035be7aab0a@oss.qualcomm.com
> 
> ---
> Harshal Dev (3):
>       drivers: tee: Add tee_find_device() to check for a TEE dev
>       firmware: qcom: Add a TEE bus based ICE back-end
>       soc: qcom: ice: Migrate to the TZ agnostic ICE APIs
> 
>  MAINTAINERS                                |   8 +
>  drivers/firmware/qcom/Kconfig              |  10 +
>  drivers/firmware/qcom/Makefile             |   1 +
>  drivers/firmware/qcom/qcom_ice_tee.c       | 396 +++++++++++++++++++++++++++++
>  drivers/soc/qcom/Kconfig                   |   1 +
>  drivers/soc/qcom/ice.c                     | 142 +++++++++--
>  drivers/tee/tee_core.c                     |  18 ++
>  include/linux/firmware/qcom/qcom_ice_tee.h |  32 +++
>  include/linux/tee_drv.h                    |  17 ++
>  9 files changed, 604 insertions(+), 21 deletions(-)
> ---
> base-commit: 8f7df005a7564bd7ffa75da9c3085d5b996f1e16
> change-id: 20261021-ice-migrate-tee-svc-a5cd6959ae36


I still don't understand why we need a separate TEE client driver here.

As I suggested on v2, why can't qcom_ice call tee_client_open_context()
and tee_client_open_session() directly and keep the TEE context and
session in struct qcom_ice?

The OP-TEE code can live in a separate source file compiled into
qcom_ice, similar to how drivers/nvmem/stm32-romem.c handles its OP-TEE
backend.

That avoids adding tee_find_device(), avoids 'select QCOM_ICE_TEE'
ignoring CONFIG_TEE dependencies, removes the global __ice_tee pointer,
and eliminates synchronizing probe and removal between two separate
drivers.

In particular, tee_find_device() does not actually solve the probe
ordering problem.  OP-TEE calls tee_device_register() before
optee_enumerate_devices(), so tee_find_device() can succeed before
qcom_ice_tee has probed. 

Opening the ICE PTA session directly from qcom_ice avoids depending on
enumeration altogether.

Jens and Sumit, would that direct approach be acceptable from the TEE
side?

If so, the remaining question is how to distinguish OP-TEE not having
probed yet from OP-TEE not being present at all, so we neither disable
ICE prematurely nor defer storage probing forever. 

For DT-based OP-TEE, stm32-romem.c checks for an enabled
"linaro,optee-tz" DT node and defers only when it is present.

Would checking DT for "linaro,optee-tz" and "qcom,scm" be sufficient for
the platforms this series targets, or do we also need to handle FF-A
OP-TEE without a DT node?

- Eric
