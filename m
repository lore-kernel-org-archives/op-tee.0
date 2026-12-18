Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2425606A680
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=1CaJkuK7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NX7dnj//
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 012565038F
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588546;
	bh=3N/zbGDtKGa/SKJwaRUj90khh2nvPjgBkcq7F7G4YX4=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=1CaJkuK7x1CJgrLd1GKCsJalGeVgXnoV1lV3if+J4USKvTCYPI9PU3hhaGD8r2DYC
	 TUiv4eS6OlxrfswwCQQSg4wgvaPpGXDoJpxPVKJRpbOOZkOb/C8P8CnyvdhG0KZ7zX
	 NppvwQRgzlMJr3inEVGoO6NoQAWVjgzGalD6dSsepUooMvQ3UVgPiXfFDrAZePt95h
	 /rXxh2fFRFmE3aIYUlfbYjQ50DcOqevhXbKD5waJLTbYw5NyhS9VAZoUAOYv7B8vT8
	 L1cRcjk5GVE9/ks/bBiOXkdaV1z7GB3oTbXwDyUs//r0KBnjZRMKsDuQIV1zRBC65q
	 Mm12FSabEFPfQ==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 114F350352
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:08 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NX7dnj//;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CC1EA6129A;
	Fri, 18 Dec 2026 10:08:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135491F000D9;
	Fri, 18 Dec 2026 10:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588487;
	bh=7uCey4QD43+AE9P/ubQbaSzqb8Tg3OdDPpU9nmzGxGM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NX7dnj//1jas5yovgjiK6bQvWoppswayckd6Z1r3sR1M8WaQHUcO9j1S9SrQEqVZm
	 lSQdja0sDla0LaGjKOc0wMLCKyA87xUZkf8kUDSyJGXmwSVynf2ofGTHpityvQX+pk
	 XBVpCxSyjTGxgQz5o0VL8LTrcZc6hgmRg+E9wAXIsxD4WwOXbFqi0P3q+GNDf2tK5l
	 D4hBsRUKfBVNsJvyXTCGhntyd2lGZsVYJgehs2XhSa92DX1DNnUV0LPar54Zcx6zWP
	 NITafBqwUGMjSVUA6SIfAZjucK9Ws0ua4Vrzm3arPDVE8Z5o6oXjfCSzlrsJs5WQdS
	 yqNb0ueS93glQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 03/10] tee: qcomtee: Validate QTEE message buffer
 offsets and sizes
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-4-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-4-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.11417875550231922274.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4231; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=3N/zbGDtKGa/SKJwaRUj90khh2nvPjgBkcq7F7G4YX4=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWX9vepu1etPEqxXxx3mCBPk3ud5w4Lm1sk5h8of7T
 VN9NHW7O0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAiAhKMDFMmWem+OuZcHFxW
 1icl15U58emkx0+Vv79NO5zDs4Ll+kKG/3mx8evezz+byGJpzbd3/cWSv0I75is1ahzsTq99IX/
 Vmh8A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.60 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	MID_RHS_NOT_FQDN(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 114F350352
X-Spamd-Bar: -------
Message-ID-Hash: B7L6TYPKTCL2T7IQQ7R4J2JLYAFWPAX6
X-Message-ID-Hash: B7L6TYPKTCL2T7IQQ7R4J2JLYAFWPAX6
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/B7L6TYPKTCL2T7IQQ7R4J2JLYAFWPAX6/>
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

> qcomtee_update_args() copies output buffers using the offset and size
> returned in the QTEE message without checking that the size fits in the
> caller's destination buffer or that offset + size stays within
> oic->in_msg.size.  Similarly, qcomtee_prepare_args() parses callback
> arguments from oic->out_msg without validating the total argument count
> or checking that each buffer's offset + size fits within
> oic->out_msg.size.
> 
> Validate buffer sizes, offsets (using check_add_overflow()), and
> callback argument counts against the backing message and caller buffer
> bounds.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-d85a2dc7-1b6f-419e-9487-a52f763aeb3f
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
>
> diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
> index 2f85fbaad4f6..8567d2954a31 100644
> --- a/drivers/tee/qcomtee/core.c
> +++ b/drivers/tee/qcomtee/core.c
> @@ -495,11 +495,23 @@ static int qcomtee_update_args(struct qcomtee_arg *u,
>  
>  	ob = ib;
>  	qcomtee_arg_for_each_output_buffer(i, u) {
> +		size_t offset = msg->args[ob].b.offset;
> +		size_t size = msg->args[ob].b.size;
> +		size_t end;
>  		void *msgptr; /* Address of buffer payload: */
> +
> +		if (size > u[i].b.size ||
> +		    check_add_overflow(offset, size, &end) ||
> +		    end > oic->in_msg.size) {
> +			ret = -EINVAL;
> +			ob++;
> +			continue;
> +		}
> +
>  		/* QTEE can override the size to a smaller value. */
> -		u[i].b.size = msg->args[ob].b.size;
> +		u[i].b.size = size;
>  
> -		msgptr = qcomtee_msg_offset_to_ptr(msg, msg->args[ob].b.offset);
> +		msgptr = qcomtee_msg_offset_to_ptr(msg, offset);
>  		/* Userspace client or kernel client!? */
>  		if (!(u[i].flags & QCOMTEE_ARG_FLAGS_UADDR))
>  			memcpy(u[i].b.addr, msgptr, u[i].b.size);
> @@ -545,17 +557,43 @@ static int qcomtee_prepare_args(struct qcomtee_object_invoke_ctx *oic)
>  	/* Use the output message buffer in 'oic'. */
>  	msg = oic->out_msg.addr;
>  
> +	if (qcomtee_msg_args(msg) > QCOMTEE_ARGS_MAX ||

Is there any value add with this check? The counts are 4-bit fields, so
qcomtee_msg_args() can't go beyond 60 which is already below
QCOMTEE_ARGS_MAX. Similarly, struct_size() for 60 args is well within
the 4K outbound buffer (MAX_OUTBOUND_BUFFER_SIZE). I would rather drop it.

> +	    struct_size(msg, args, qcomtee_msg_args(msg)) > oic->out_msg.size) {
> +		oic->u[0].type = QCOMTEE_ARG_TYPE_INV;
> +		return -EINVAL;
> +	}
> +
>  	qcomtee_msg_for_each_input_buffer(i, msg) {
> -		oic->u[i].b.addr =
> -			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
> -		oic->u[i].b.size = msg->args[i].b.size;
> +		size_t offset = msg->args[i].b.offset;
> +		size_t size = msg->args[i].b.size;
> +		size_t end;
> +
> +		if (check_add_overflow(offset, size, &end) ||
> +		    end > oic->out_msg.size) {
> +			oic->u[i].b.addr = NULL;
> +			oic->u[i].b.size = 0;
> +			ret = -EINVAL;
> +		} else {
> +			oic->u[i].b.addr = qcomtee_msg_offset_to_ptr(msg, offset);
> +			oic->u[i].b.size = size;
> +		}
>  		oic->u[i].type = QCOMTEE_ARG_TYPE_IB;
>  	}
>  
>  	qcomtee_msg_for_each_output_buffer(i, msg) {
> -		oic->u[i].b.addr =
> -			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
> -		oic->u[i].b.size = msg->args[i].b.size;
> +		size_t offset = msg->args[i].b.offset;
> +		size_t size = msg->args[i].b.size;
> +		size_t end;
> +
> +		if (check_add_overflow(offset, size, &end) ||
> +		    end > oic->out_msg.size) {
> +			oic->u[i].b.addr = NULL;
> +			oic->u[i].b.size = 0;
> +			ret = -EINVAL;
> +		} else {
> +			oic->u[i].b.addr = qcomtee_msg_offset_to_ptr(msg, offset);
> +			oic->u[i].b.size = size;
> +		}
>  		oic->u[i].type = QCOMTEE_ARG_TYPE_OB;

qcomtee_get_async_buffer() also computes the async buffer offset from the
same QTEE provided msg->args[i].b.size values without any bounds check,
so "oic->out_msg.size - offset" can wrap around. Similarly async_release()
trusts msg->counts. Shouldn't these be covered too?

Amirreza, can you take a look at this one?

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
