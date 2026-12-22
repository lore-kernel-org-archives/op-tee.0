Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167D9606A31A
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=khC0mzm6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln6LbyJP
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 6B48050351
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797922241;
	bh=nTASBy55W9ceAXryTCeB+HPURLOchUw+7S4kEPnzYFs=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=khC0mzm6ky0ULQHdQDrBdwoJbQ+LdzNFg1DGU9MWOP8ALzBmLgYCVHUa/ferZIdFu
	 2h22szzUfXHVr1qmaRtSa27exJSvE3iKhtbGLTKuzdlKCApuePBAI0m/C8ucrMQ6gi
	 9tRaFDIN2wol2BH+yxAvylu9UU4V9i3RLbXDoj98Y496K/cTipJ0PlSWC+Qf0fWwcz
	 WdpLpy2pWeBgMbV+n13+iZ2M1aYj+egtabDB8FRbP5CK59sVoaoKXWwTm0OUriwWhB
	 UH6Vfbs3jvxSiy+AxVbTsFC/m8W8XumYr8/+tpduEiRpsspPRzZjcYAreKmvx09IGp
	 C59fAwi+EJDLg==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id C676340AB7
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:50:36 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln6LbyJP;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12FED439D6;
	Tue, 22 Dec 2026 06:50:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC0B1F000D9;
	Tue, 22 Dec 2026 06:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922236;
	bh=csIy5gYjcnAN1RspJng5rpcI1HGL2Cub0YGOcmv2DV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ln6LbyJPgrtSy2TwIFEl7BRxkfSKPVNG3KrfPJfbR1IJdmLuph70roKexyKXwUIK6
	 zL168JiiSFZIcgjOw/oxwmebP3gXPgBZZwKtlqE/bFYwnqmxxyfjO3gp+OtIqtZ2XQ
	 vw0SkUZ1q/i9oNGfKPQIU54qI8wH+dpBxsjUoHOgLYXnu1lwrbFWmcXTW8HWUgS738
	 eD36OJdJWTahFyL+umLz1EqfzC2s5k8wP5CxRvjsFKpfKV1b67wJMUbv1UZQ4SaBS/
	 4FgNCiqQVFeNCpDulPqSCl0DYh6K7qRfUyCmgKiRAuhWD1GAk5GbMclAhV2eTRVYog
	 QrM0unf80pZ6Q==
Message-ID: <sashiko-outbox-283894@kernel.org>
Subject: Re: [PATCH v3 2/3] firmware: qcom: Add a TEE bus based ICE back-end
To: "Harshal Dev" <harshal.dev@oss.qualcomm.com>, "Eric Biggers" <ebiggers@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, "Neeraj
 Soni" <neeraj.soni@oss.qualcomm.com>, "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>, "Sumit
 Garg" <sumit.garg@oss.qualcomm.com>, "Selvam Sathappan Periakaruppan" <selvam.periakaruppan@oss.qualcomm.com>, "Jens
 Wiklander" <jens.wiklander@oss.qualcomm.com>
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-2-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
 <20261222-ice-migrate-tee-svc-v3-2-223c4c4d630b@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:50:31 +0000
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.00 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[100.00%];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	MIME_GOOD(-0.10)[text/plain];
	REPLYTO_DN_EQ_FROM_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	REPLYTO_DOM_NEQ_FROM_DOM(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[kernel.org:+];
	REPLYTO_DOM_NEQ_TO_DOM(0.00)[];
	MISSING_XM_UA(0.00)[];
	DNSWL_BLOCKED(0.00)[172.234.252.31:from,100.103.45.18:received];
	NEURAL_HAM(-0.00)[-0.996];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	FROM_NO_DN(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	HAS_REPLYTO(0.00)[sashiko-reviews@lists.linux.dev]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: C676340AB7
X-Spamd-Bar: -------
Message-ID-Hash: PPHPYPHRAXBXNN77E6O5FDLWDLNNL5XQ
X-Message-ID-Hash: PPHPYPHRAXBXNN77E6O5FDLWDLNNL5XQ
X-MailFrom: sashiko-bot@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Basant Kumar <basantk@qti.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/PPHPYPHRAXBXNN77E6O5FDLWDLNNL5XQ/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: sashiko-bot--- via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] firmware: qcom: uninitialized out_buf passed to
  memzero_explicit()
- [High] firmware: qcom: dangling __ice_tee UAF and unguarded
  dereferences
- [High] firmware: qcom: missing qcom_ice_tee.h stubs and Kconfig
  dependency mismatch
- [Medium] firmware: qcom: unzeroed ICE key SHM buffers freed on error
  paths
- [Medium] firmware: qcom: qcom_ice_tee_is_available() races OP-TEE PTA
  probe
- [Low] firmware: qcom: promptless QCOM_ICE_TEE Kconfig breaks
  COMPILE_TEST
- [Low] firmware: qcom: ICE TEE client includes internal
  linux/tee_core.h
--

commit 588b767f9e099aeabda2070c1db2034004287689
Author: Harshal Dev <harshal.dev@oss.qualcomm.com>

firmware: qcom: Add a TEE bus based ICE back-end

This commit adds a TEE client driver that forwards Inline Crypto Engine
(ICE) requests to the OP-TEE ICE Pseudo-TA, supporting key management
and hardware-wrapped key operations.

> diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
> index 3ad22f8fc3e5f..e2b61a9a2a2fa 100644
> --- a/drivers/firmware/qcom/Kconfig
> +++ b/drivers/firmware/qcom/Kconfig
> @@ -25,6 +25,16 @@ config QCOM_PAS_TEE
>  	  Enable the generic Peripheral Authentication Service (PAS) provided
>  	  by the firmware TEE implementation as the backend.
> =20
> +config QCOM_ICE_TEE
> +	tristate
> +	depends on ARCH_QCOM || COMPILE_TEST
> +	depends on TEE
> +	depends on !CPU_BIG_ENDIAN
> +	default m if ARCH_QCOM
> +	help
> +	  Enable the generic Inline Crypto Engine (ICE) firmware service with
> +	  TEE implementation as a backend.
> +

[Severity: Low]
Should QCOM_ICE_TEE have a prompt string on tristate, like QCOM_PAS_TEE
above it?  Without a prompt, the help text is unreachable, COMPILE_TEST
builds without ARCH_QCOM leave the driver disabled, and ARCH_QCOM builds
with CONFIG_MODULES=3Dn cannot enable it on their own.

> diff --git a/drivers/firmware/qcom/qcom_ice_tee.c b/drivers/firmware/qcom=
/qcom_ice_tee.c
> new file mode 100644
> index 0000000000000..ef71dca58833a
> --- /dev/null
> +++ b/drivers/firmware/qcom/qcom_ice_tee.c
> @@ -0,0 +1,396 @@

[ ... ]

> +#include <linux/tee_core.h>

[Severity: Low]
Does this TEE client driver need to include linux/tee_core.h?  That header
is internal to TEE provider drivers under drivers/tee/, whereas client
drivers such as qcom_pas_tee.c include linux/tee_drv.h where struct
tee_device is opaque.  Exposing a client helper to release the device from
tee_find_device() would avoid reaching into &tee->dev in
qcom_ice_tee_is_available().

[ ... ]

> +	ret =3D tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
> +	if (ret < 0 || inv_arg.ret !=3D 0) {
> +		dev_err(__ice_tee->dev,
> +			"ICE generate_key failed, ret=3D%d, err=3D0x%x\n",
> +			ret, inv_arg.ret);
> +		ret =3D ret ?: -EINVAL;
> +		goto exit;
> +	}
> +
> +	buf =3D tee_shm_get_va(key_shm, 0);
> +	if (IS_ERR(buf)) {
> +		ret =3D PTR_ERR(buf);
> +		goto exit;
> +	}
> +
> +	out_size =3D param[0].u.memref.size;
> +	if (out_size !=3D lt_key_size) {
> +		ret =3D -EINVAL;
> +		goto clear;
> +	}
> +
> +	memcpy(lt_key, buf, out_size);
> +clear:
> +	memzero_explicit(buf, lt_key_size);
> +exit:
> +	tee_shm_free(key_shm);
> +	return ret;

[Severity: Medium]
As reported by Konrad Dybcio on v1 [1], can these error paths free key_shm
without wiping key material first?

tee_shm_free() returns dynamic shared memory pages directly to the buddy
allocator via free_pages_exact() without clearing them.  Because
tee_shm_get_va() is deferred until after tee_client_invoke_func(), a
failure after the TA writes partial key data into key_shm skips
memzero_explicit().

qcom_ice_tee_wrapped_key_call() has the same issue for out_shm on an
invoke failure or an out_size !=3D out_buf_size mismatch, where OP-TEE may
have already written key material or plaintext sw_secret into out_shm.
Fetching the virtual address right after tee_shm_alloc_kernel_buf() would
allow the exit path to wipe the buffer unconditionally.

[ ... ]

> +	struct tee_shm *in_shm =3D NULL;
> +	struct tee_shm *out_shm =3D NULL;
> +	size_t out_buf_size;
> +	u8 *in_buf;
> +	u8 *out_buf;
> +	int ret;

[ ... ]

> +	ret =3D tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
> +	if (ret < 0 || inv_arg.ret !=3D 0) {
> +		dev_err(__ice_tee->dev,
> +			"ICE cmd %u failed, ret=3D%d, err=3D0x%x\n",
> +			cmd, ret, inv_arg.ret);
> +		ret =3D ret ?: -EINVAL;
> +		goto exit;
> +	}
> +
> +	if (out && out_size) {
> +		out_buf_size =3D param[1].u.memref.size;
> +		if (out_size !=3D out_buf_size) {
> +			ret =3D -EINVAL;
> +			goto exit;
> +		}
> +
> +		out_buf =3D tee_shm_get_va(out_shm, 0);
> +		if (IS_ERR(out_buf)) {
> +			ret =3D PTR_ERR(out_buf);
> +			goto exit;
> +		}
> +		memcpy(out, out_buf, out_buf_size);
> +	}
> +exit:
> +	if (in_shm && !IS_ERR(in_shm)) {
> +		if (in_buf && !IS_ERR(in_buf))
> +			memzero_explicit(in_buf, in_size);
> +		tee_shm_free(in_shm);
> +	}
> +	if (out_shm && !IS_ERR(out_shm)) {
> +		if (out_buf && !IS_ERR(out_buf))
> +			memzero_explicit(out_buf, out_size);
> +		tee_shm_free(out_shm);
> +	}

[Severity: Critical]
Can this pass an uninitialized out_buf pointer to memzero_explicit()?

out_buf is left uninitialized on the stack while out_shm is allocated
before tee_client_invoke_func().  If tee_client_invoke_func() fails or
out_size !=3D out_buf_size, control jumps to exit before out_buf is
assigned, so memzero_explicit(out_buf, out_size) overwrites out_size bytes
at a wild address.

An unprivileged local user can reach this via FS_IOC_ADD_ENCRYPTION_KEY
with FSCRYPT_KEY_SPEC_TYPE_IDENTIFIER and FSCRYPT_ADD_KEY_FLAG_HW_WRAPPED
by supplying an invalid wrapped key to fscrypt_derive_sw_secret() ->
qcom_ice_tee_derive_sw_secret(), causing kernel memory corruption or a
panic.

[ ... ]

> +bool qcom_ice_tee_is_available(void)
> +{
> +	struct tee_device *tee =3D tee_find_device(optee_ctx_match);
> +
> +	if (tee) {
> +		put_device(&tee->dev);
> +		return true;
> +	}
> +
> +	return false;
> +}
> +EXPORT_SYMBOL_GPL(qcom_ice_tee_is_available);

[Severity: Medium]
Can qcom_ice_tee_is_available() race with OP-TEE PTA enumeration during
boot?

In optee_probe(), tee_device_register(optee->teedev) publishes the TEE
device on tee_class before optee_enumerate_devices() probes the ICE PTA
and sets __ice_tee:

CPU0                                CPU1
optee_probe()
  tee_device_register(optee->teedev)
                                    qcom_ice_create()
                                      qcom_ice_tee_is_available() -> true
                                      qcom_ice_tee_svc_available() -> false
                                      return -EOPNOTSUPP  <-- probe fails
  optee_enumerate_devices(...)
    qcom_ice_tee_probe()
      smp_store_release(&__ice_tee, ...)

In commit "soc: qcom: ice: Migrate to the TZ agnostic ICE APIs",
qcom_ice_create() only returns -EPROBE_DEFER when
qcom_ice_tee_is_available() is false, and fails permanently with
-EOPNOTSUPP when qcom_ice_tee_svc_available() is false, leaving ICE
disabled for the boot.

[ ... ]

> +	smp_store_release(&__ice_tee, ice_tee);
> +
> +	return 0;
> +
> +err_sess:
> +	tee_client_close_context(ice_tee->ctx);
> +	return ret;
> +}
> +
> +static void qcom_ice_tee_remove(struct tee_client_device *teedev)
> +{
> +	tee_client_close_session(__ice_tee->ctx, __ice_tee->session_id);
> +	tee_client_close_context(__ice_tee->ctx);
> +}

[Severity: High]
Does qcom_ice_tee_remove() leave a dangling __ice_tee pointer and race
with concurrent callers?

qcom_ice_tee_remove() closes the session and frees ice_tee->ctx via
tee_client_close_context(), after which devres frees ice_tee, without
clearing __ice_tee or draining in-flight API calls:

CPU0                              CPU1
qcom_ice_tee_remove()             qcom_ice_tee_invalidate_key()
  tee_client_close_session(...)
  tee_client_close_context(ctx)
    kfree(ctx)
  devres_release_all()
    kfree(ice_tee)
                                  tee_client_invoke_func(__ice_tee->ctx,
                                                         ...)
                                    <-- use-after-free

Because __ice_tee remains non-NULL, qcom_ice_tee_svc_available() also
continues returning true after unbind, so later calls hit the same
use-after-free.

In addition, the operational functions (such as
qcom_ice_tee_invalidate_key() and qcom_ice_tee_has_wrapped_key_support())
dereference __ice_tee directly without smp_load_acquire() or a NULL check;
in commit "soc: qcom: ice: Migrate to the TZ agnostic ICE APIs", calling
qcom_ice_tee_has_wrapped_key_support() before __ice_tee is published
triggers a NULL pointer dereference.  Synchronizing teardown with a lock
or SRCU and checking the loaded pointer for NULL would avoid both issues.

> diff --git a/include/linux/firmware/qcom/qcom_ice_tee.h b/include/linux/f=
irmware/qcom/qcom_ice_tee.h
> new file mode 100644
> index 0000000000000..08afa23eb9d0a
> --- /dev/null
> +++ b/include/linux/firmware/qcom/qcom_ice_tee.h
> @@ -0,0 +1,32 @@

[ ... ]

> +int qcom_ice_tee_invalidate_key(u32 index);
> +int qcom_ice_tee_set_key(u32 index, const u8 *key, u32 key_size,
> +			 enum qcom_ice_cipher cipher, u32 data_unit_size);
> +int qcom_ice_tee_generate_key(u8 *lt_key, size_t lt_key_size);
> +int qcom_ice_tee_import_key(const u8 *raw_key, size_t raw_key_size,
> +			    u8 *lt_key, size_t lt_key_size);
> +int qcom_ice_tee_prepare_key(const u8 *lt_key, size_t lt_key_size,
> +			     u8 *eph_key, size_t eph_key_size);
> +int qcom_ice_tee_derive_sw_secret(const u8 *eph_key, size_t eph_key_size,
> +				  u8 *sw_secret, size_t sw_secret_size);
> +bool qcom_ice_tee_has_wrapped_key_support(void);
> +bool qcom_ice_tee_svc_available(void);
> +bool qcom_ice_tee_is_available(void);

[Severity: High]
Should these declarations provide IS_REACHABLE(CONFIG_QCOM_ICE_TEE)
fallback stubs?

QCOM_ICE_TEE depends on TEE and !CPU_BIG_ENDIAN, but without fallback
stubs or an ops registration layer, commit "soc: qcom: ice: Migrate to the
TZ agnostic ICE APIs" unconditionally selects QCOM_ICE_TEE from
QCOM_INLINE_CRYPTO_ENGINE.  Because MMC_SDHCI_MSM and SCSI_UFS_QCOM select
QCOM_INLINE_CRYPTO_ENGINE without depending on TEE or !CPU_BIG_ENDIAN,
this causes unmet Kconfig dependency warnings and link failures on
CONFIG_TEE=3Dn, CONFIG_CPU_BIG_ENDIAN=3Dy, or built-in ICE with CONFIG_TEE=
=3Dm.

[1] https://lore.kernel.org/r/0b389532-a917-49fc-a827-3b90d3ffd95b@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ice-migrat=
e-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com?part=3D2
