Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F924606A31A
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=dFiMHWfo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5axMsnj
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id BF4FD4571E
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797922115;
	bh=W8tnw2qVycoy/+aYBqrw+I1ojbO8HhYWdz06ONvOmbI=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=dFiMHWfoE4DXwwkc4+tEyZ8GaKDO8i54SUJFiVbu2KjACmCw7Xvytre1KlG+Tiafz
	 gVJ0VBHDqiE1toFimqR8ZfewmGH8AzFh44EhczUeq11QCrea9i0Cg5ucpPvID0jBAL
	 VOyNfPlug3SaJAwEj4rZkMnuAGLqIV3/0ovU1l0z4FYnQyUyMQ8Pp1a0vn/rcYu7NW
	 GBJ+JpOYYOZRV6im6DDuE1ImzBlHGpsputQNbuGQBtoUynDxs8/mip/GD21hZ3glVw
	 JU1HcOSqdlC9Y2i5T4PIu5A/7m6nnEtwfl7sYUJDxJnZuec9JeQVEc8CkP/0U6FxUy
	 oHQH5UFqoZslQ==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 71C1B40AB7
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:48:31 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5axMsnj;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E3447600FB;
	Tue, 22 Dec 2026 06:48:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F070C1F000D9;
	Tue, 22 Dec 2026 06:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922110;
	bh=mUf5P8YWqF2snqZi0bZqEFNYTgHzEmFOki6xCwJqH44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L5axMsnjQceg4IUT5Nz7vGXtH5wPS+LoKhvCqdRRQoopdjG/te7LpggibDfWuKMjh
	 oToGZjhAmCzgyCC0ZdQ3ssqOSCWlv7QleA6un/EBo5bUyllBzx/PwwvXeLPdIdF3aZ
	 thcfKyDQ9EJ+C7CMV1MmU1R0k+7AXSCESbljLUuu9Xnc2KlBSoYnrMKyBx0wu65Mp2
	 hGF5riUm4iv6D1X8JulOqUp3uPiLHOA2cce/a/utr+idKipk18O2uK4MPEFEDJ9lBm
	 yqMqo1TJsVAxL31VFWpJWEToAcZ42Qbije/2bbnRXQnhXcF8sI5A5SKwRIHUZgiO02
	 HWb8xJtGDvkiw==
Message-ID: <sashiko-outbox-283890@kernel.org>
Subject: Re: [PATCH v3 1/3] drivers: tee: Add tee_find_device() to check for
 a TEE dev
To: "Harshal Dev" <harshal.dev@oss.qualcomm.com>, "Eric Biggers" <ebiggers@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, "Neeraj
 Soni" <neeraj.soni@oss.qualcomm.com>, "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>, "Sumit
 Garg" <sumit.garg@oss.qualcomm.com>, "Selvam Sathappan Periakaruppan" <selvam.periakaruppan@oss.qualcomm.com>, "Jens
 Wiklander" <jens.wiklander@oss.qualcomm.com>
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-1-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
 <20261222-ice-migrate-tee-svc-v3-1-223c4c4d630b@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:48:29 +0000
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.10 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	REPLYTO_DN_EQ_FROM_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	REPLYTO_DOM_NEQ_FROM_DOM(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	MIME_TRACE(0.00)[0:+];
	REPLYTO_DOM_NEQ_TO_DOM(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	MISSING_XM_UA(0.00)[];
	NEURAL_HAM(-0.00)[-0.998];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	FROM_NO_DN(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	HAS_REPLYTO(0.00)[sashiko-reviews@lists.linux.dev]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 71C1B40AB7
X-Spamd-Bar: -------
Message-ID-Hash: YR2LW74DCGV3TORJEGRFLYJV3MGDPRM3
X-Message-ID-Hash: YR2LW74DCGV3TORJEGRFLYJV3MGDPRM3
X-MailFrom: sashiko-bot@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Basant Kumar <basantk@qti.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/YR2LW74DCGV3TORJEGRFLYJV3MGDPRM3/>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] tee: tee_find_device() returns incomplete tee_device type in
  tee_drv.h
- [Medium] tee: tee_find_device() does not acquire tee_device_get()
  reference
- [Low] tee: tee_find_device() omits data parameter for match callback
--

commit 9ebdefbb1e3dce558b3b8b2607c9310cb95a5513
Author: Harshal Dev <harshal.dev@oss.qualcomm.com>

drivers: tee: Add tee_find_device() to check for a TEE dev

This commit adds and exports tee_find_device() to search the TEE class
for a device matching a caller-provided predicate.

> diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
> index 1aac50c7c1de7..e28eb22b4d494 100644
> --- a/drivers/tee/tee_core.c
> +++ b/drivers/tee/tee_core.c
> @@ -1354,6 +1354,24 @@ tee_client_open_context(struct tee_context *start,
>  }
>  EXPORT_SYMBOL_GPL(tee_client_open_context);
> =20
> +struct tee_device *tee_find_device(int (*match)(struct tee_ioctl_version=
_data *,
> +						const void *))
> +{
> +	struct tee_ioctl_version_data v;
> +	struct match_dev_data match_data =3D { &v, NULL, match };

[Severity: Low]
Should tee_find_device() also take a const void *data argument to pass to
match()?

It uses the same two-argument match callback signature as
tee_client_open_context(), yet hardcodes NULL in match_data and does not
document that the second argument is always NULL.  Accepting const void *da=
ta
would keep the two APIs consistent and let callers pass match criteria.

> +	struct device *dev;
> +
> +	if (!match)
> +		return NULL;
> +
> +	dev =3D class_find_device(&tee_class, NULL, &match_data, match_dev);
> +	if (!dev)
> +		return NULL;
> +
> +	return container_of(dev, struct tee_device, dev);
> +}

[Severity: Medium]
Can tee_find_device() return a device that is concurrently being
unregistered, leaving its driver state freed?

class_find_device() only takes a reference on teedev->dev, which defers
kfree(teedev).  Device liveness is synchronized via tee_device_get() and
teedev->c_no_users instead, so tee_device_unregister() can finish and let
the backend driver free driver_data while a caller holds the pointer:

CPU0                              CPU1
tee_find_device()
  class_find_device(...)
                                  tee_device_unregister()
                                    cdev_device_del(...)
                                    tee_device_put(teedev)
                                    wait_for_completion(&c_no_users)
                                    teedev->pool =3D NULL
                                  tstee_remove()
                                    kfree(tstee)
  return teedev  <-- desc/pool NULL, driver_data freed

Any caller reading teedev->desc, teedev->pool, or driver_data then hits a
NULL pointer dereference or use-after-free.  Taking tee_device_get() and
skipping unregistering devices like tee_client_open_context(), or dropping
the reference internally and returning a bool, would close this window.

> diff --git a/include/linux/tee_drv.h b/include/linux/tee_drv.h
> index f3c5e106d853e..f592c07b7894c 100644
> --- a/include/linux/tee_drv.h
> +++ b/include/linux/tee_drv.h
> @@ -215,6 +215,23 @@ tee_client_open_context(struct tee_context *start,
>  				     const void *),
>  			const void *data, struct tee_ioctl_version_data *vers);
> =20
> +/**
> + * tee_find_device() - Find a TEE device matching a predicate
> + * @match: function to check TEE device version/capabilities
> + *
> + * This function searches the TEE class and returns the first TEE device=
 for
> + * which @match() returns true.
> + *
> + * On success, the returned device has an active reference from
> + * class_find_device(). The caller must drop that reference with
> + * put_device(&teedev->dev) when the device is no longer needed.
> + *
> + * Returns a pointer to a matching struct tee_device, or %NULL if none is
> + * found.
> + */
> +struct tee_device *
> +tee_find_device(int (*match)(struct tee_ioctl_version_data *, const void=
 *));

[Severity: Medium]
Can a TEE client driver compile put_device(&teedev->dev) when including
only include/linux/tee_drv.h?

include/linux/tee_drv.h only forward-declares struct tee_device, while the
full definition lives in the internal provider header
include/linux/tee_core.h.  Because no release helper is exported in
tee_drv.h, client callers are forced to include tee_core.h.

Including tee_core.h breaks the client/provider header boundary and
exposes tee_device_put(), which decrements teedev->num_users instead of
the struct device refcount from class_find_device() and corrupts num_users
if called by mistake.

Returning a bool after calling put_device() internally, or exporting a
paired put helper in tee_drv.h, would keep struct tee_device opaque.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ice-migrat=
e-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com?part=3D1
