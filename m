Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E288606A33B
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=SrgPbtSz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3VzBHXv
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id E647150389
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588633;
	bh=TmIRYQIZURutmaYDmUB4SRZjwSxX0qUNay6ZCLfLYoY=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=SrgPbtSzQMEB6GLEYKoOQbvCRCBHmw3cH6mb+RkrVnCqHXATGpZaagrnpqIkVjsyC
	 gtdQJwTkvn5QyOeBYjxKjYCZRtji/8OUfRlkvlk6fZs7ZmIC0lh99LJX55aHuq/Ohz
	 9r51dfnRsxCPRx+edxTEAIUkzs+8RW3OQHgJ/xILqRzOSEqHKh6xpZ/Cobnugv2O8j
	 tmxq9leLfzYkDrmj5PHKkTpwEcgjpGqf0OswrL5bmy5CYda1KAIqC/71Cf/IF+dU+f
	 Ayp7+8ky2YSVDYsAxtET1BXj6353E4amg2xmqL3w/0/3xJhSJWSbFWG0WEwnKSdBr1
	 I9p/uCNelPhqA==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 7AF8A50387
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:17 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3VzBHXv;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F199C45799;
	Fri, 18 Dec 2026 10:08:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AFE1F000D9;
	Fri, 18 Dec 2026 10:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588496;
	bh=bT/sRxQC/SJYClZmdR87NN0WwYKuj8wRZBB9o4jLXkA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=P3VzBHXvPM/s0UAMbb64UhqMjsAMD75ySOigRKBBmP7NQZDhYHNLDdDGHwB4QLCNM
	 NxyE9Qi19WNc7l3vKHu22cYfZhGxr4MvmCoJk2R8hMFMBYeeIA6PkiBj1QspzU6QuN
	 Y1bWAqLWi0v8hlOhN3VTTtrzlcXcV07DOLVqGHRGqPfQpMiVAWk9Hu7D2RoHhwH3Vg
	 Ev2Yvc+Y6cWCg8TXC1lPBFPGYSLU5ZVtVYBSxdC1oqM2pKolJx7x8ElhTHueviWeAV
	 opqR7f8fYq1OzPArZzHzDRCbxuEcxz7gVfle6FTIovHXO/jjgAAAXM5XaKYQgRmGdG
	 DKTIVJmeg+1Jg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 06/10] tee: optee: Initialise scan_bus_work in probe
 and cancel it on removal
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-7-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-7-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.10274972375395680598.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4040; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=TmIRYQIZURutmaYDmUB4SRZjwSxX0qUNay6ZCLfLYoY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf+01l72Nlgw4+IkW1ZFofNRWRdSFCbOmFGxY11mi
 cwHSyf3jlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIrY0M/3QTJN4UBmX+TXI8
 oqByqVv2yKklJ1Sywr/4zH3rGBKpvIaRYbNF3+tnZperle+47RFSCozYu+fGp2uM29+smnvjjo2
 1KRsA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.50 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-0.999];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,canonical.com,gmail.com,lists.trustedfirmware.org,vger.kernel.org];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[172.234.252.31:from];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 7AF8A50387
X-Spamd-Bar: -------
Message-ID-Hash: 4PKYHCDBVBX4WSLPFZCZMWG7PG3BBEOJ
X-Message-ID-Hash: 4PKYHCDBVBX4WSLPFZCZMWG7PG3BBEOJ
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Aristo Chen <aristo.chen@canonical.com>, Rodrigo Zaiden <rodrigoffzz@gmail.com>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/4PKYHCDBVBX4WSLPFZCZMWG7PG3BBEOJ/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Sumit Garg via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Sumit Garg <sumit.garg@kernel.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> optee_open() lazily calls INIT_WORK() and schedule_work() on
> optee->scan_bus_work, and optee_remove_common() only cancels
> rpmb_scan_bus_work without cancelling scan_bus_work.  A pending or
> running optee_bus_scan() can therefore run concurrently with or after
> optee_remove_common(), causing a use-after-free or racing with
> optee_unregister_devices().
> 
> Initialise optee->scan_bus_work during probe in both the SMC and FF-A
> ABIs before registering the TEE devices, and call disable_work_sync()
> on it in optee_remove_common() and the probe error paths.
> 
> Fixes: cab4a9bc06fd ("tee: optee: Remove redundant custom workqueue")
> Closes: https://sashiko.dev/#/bug/linux-fc7bfa02-c690-44cf-81db-92f6e154fee6
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
>
> diff --git a/drivers/tee/optee/core.c b/drivers/tee/optee/core.c
> index a52c1f498b99..a42dc6b1704e 100644
> --- a/drivers/tee/optee/core.c
> +++ b/drivers/tee/optee/core.c
> @@ -86,7 +86,7 @@ int optee_get_revision(struct tee_device *teedev, char *buf, size_t len)
>  	return 0;
>  }
>  
> -static void optee_bus_scan(struct work_struct *work)
> +void optee_bus_scan(struct work_struct *work)
>  {
>  	WARN_ON(optee_enumerate_devices(PTA_CMD_GET_DEVICES_SUPP));
>  }
> @@ -144,7 +144,6 @@ int optee_open(struct tee_context *ctx, bool cap_memref_null)
>  		}
>  
>  		if (!optee->scan_bus_done) {
> -			INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
>  			schedule_work(&optee->scan_bus_work);
>  			optee->scan_bus_done = true;
>  		}
> @@ -198,6 +197,7 @@ void optee_remove_common(struct optee *optee)
>  	blocking_notifier_chain_unregister(&optee_rpmb_intf_added,
>  					   &optee->rpmb_intf);
>  	cancel_work_sync(&optee->rpmb_scan_bus_work);
> +	disable_work_sync(&optee->scan_bus_work);
>  	/* Unregister OP-TEE specific client devices on TEE bus */
>  	optee_unregister_devices();
>  
> diff --git a/drivers/tee/optee/ffa_abi.c b/drivers/tee/optee/ffa_abi.c
> index 702da7d98fbc..6d15b40f929c 100644
> --- a/drivers/tee/optee/ffa_abi.c
> +++ b/drivers/tee/optee/ffa_abi.c
> @@ -1165,6 +1165,8 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
>  	if (optee_ffa_protmem_pool_init(optee, sec_caps))
>  		pr_info("Protected memory service not available\n");
>  
> +	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
> +

Rather than in the middle, can you club this init with other
initializations above?

>  	rc = tee_device_register(optee->teedev);
>  	if (rc)
>  		goto err_unregister_devices;
> @@ -1185,6 +1187,7 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
>  	return 0;
>  
>  err_unregister_devices:
> +	disable_work_sync(&optee->scan_bus_work);
>  	optee_unregister_devices();
>  	if (optee->ffa.bottom_half_value != U32_MAX)
>  		notif_ops->notify_relinquish(ffa_dev,
> diff --git a/drivers/tee/optee/optee_private.h b/drivers/tee/optee/optee_private.h
> index 94a4f251f5cf..28c002585fd5 100644
> --- a/drivers/tee/optee/optee_private.h
> +++ b/drivers/tee/optee/optee_private.h
> @@ -362,6 +362,7 @@ int optee_cancel_req(struct tee_context *ctx, u32 cancel_id, u32 session);
>  #define PTA_CMD_GET_DEVICES_RPMB	0x2
>  int optee_enumerate_devices(u32 func);
>  void optee_unregister_devices(void);
> +void optee_bus_scan(struct work_struct *work);
>  void optee_bus_scan_rpmb(struct work_struct *work);
>  int optee_rpmb_intf_rdev(struct notifier_block *intf, unsigned long action,
>  			 void *data);
> diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
> index 51624443359b..c6d1aad7954d 100644
> --- a/drivers/tee/optee/smc_abi.c
> +++ b/drivers/tee/optee/smc_abi.c
> @@ -1908,6 +1908,8 @@ static int optee_probe(struct platform_device *pdev)
>  	if (optee->smc.sec_caps & OPTEE_SMC_SEC_CAP_DYNAMIC_SHM)
>  		pr_info("dynamic shared memory is enabled\n");
>  
> +	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
> +

ditto here.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
