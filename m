Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDB0606A32E
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=39LytXT1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiYpijtC
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 7B847503A1
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797591203;
	bh=NQLSf/AbLrMRJ6PS34Z/9xeVrn8AxA/KO++qPFgoG8w=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=39LytXT17FX8xNKJixRdCwnxbFl2rV0Y29fXNUscbd1Yr2N8wRuZJFQpfN7Qf6ZY+
	 ZLA0RLH5gSaDev6heMAsybIcGFTQXvCHZ+s8StckGScGbUgqRzdaHbDcAo89F+fUKZ
	 cQCq5Tz/VkXMWd65PbVesrKjYePALgZpC/xDDknaicHBdozf64n93aVXZgdyUBdRWs
	 aRvfDWngA5U1ydxS4Di4gFSTc+pxnSd+enhFvAMfCjY7GR/U3PMcgNNPshoYg0q3gk
	 8WRaEy+/ZXcntlccyufISQj4bRACVFLzeAV5GRA0za0xbJyHLWsu6YQlu3BxsjcS+U
	 oRWVMZoXc8Sow==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 9C52045278
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:53:18 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiYpijtC;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0AD8C42E8A;
	Fri, 18 Dec 2026 10:53:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009A41F000D9;
	Fri, 18 Dec 2026 10:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591197;
	bh=GK5q9KDZqGPcnrwrYyrpZ0Tf/MyPhn/851SGUeZRQQY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NiYpijtC7HvuTdOi2BNRlMBsu91D5yHDRDJhX3gT1+GrP7fqXG1qWxb8DxzjGFB/H
	 KeFYesrE88UqvkB7ArpT7M9hyXAAYn4BfhgUYH73nFPcyFLTPEEI1klpG5LjNNcIsC
	 toU9MygQXKyv1AXLSlmS7Y7odbfLbOPnZcyDxR9/MtbWrNgFYtigffZ2L+4c/BwC98
	 7dW7ubtSANZbQ2WJOW4sCHa4TRsL/vS2/Nxqs/+RH3aUTY2JKbde2HBLOQv/gtoCGa
	 C3nM9blDNh3H0QFi18t9+EEhJILsimkCROei++0+9qBb1ER3bKpF+6q0yCC+jP7589
	 z+yUzzNGpJ6Ow==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] tee: avoid phys_addr_t truncation in static
 protected memory pool
To: Jingyi Sun <1045704958@qq.com>
In-Reply-To: <tencent_808420E165D0F45BE84E71DD3D75EF2BA209@qq.com>
References: <20261206113813.9768-1-1045704958@qq.com>
 <tencent_808420E165D0F45BE84E71DD3D75EF2BA209@qq.com>
Date: Fri, 18 Dec 2026 16:23:06 +0530
Message-Id: <179759118652.13118.15839115083325888568.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2167; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=NQLSf/AbLrMRJ6PS34Z/9xeVrn8AxA/KO++qPFgoG8w=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVBaZ5z7y3sendh9TSmSLPV/8M3ZGy4t+T2W9kNZXvO
 sus3LghrqOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAm4nuB4X+F6TKjBBVpztTl
 vzbJennuKFDv+PP26MqKiLsqaYsTt9sx/A9LlQ49J3wr7BzzPnfOinKGhBNtBy7/tl5Z6pjeGHb
 rHQ8A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [0.50 / 15.00];
	URL_BACKSLASH_PATH(4.00)[64.0.0.0];
	BAYES_HAM(-3.00)[100.00%];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	URL_NUMERIC_IP(3.00)[64.0.0.0];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	MID_RHS_NOT_FQDN(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_TO(0.00)[qq.com];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_IN_DNSWL_NONE(0.00)[172.234.252.31:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	NEURAL_HAM(-0.00)[-0.991];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 9C52045278
X-Spamd-Bar: /
Message-ID-Hash: 4W57T4KCJ3LTHGXGVZGO3LFJB2X4VFU7
X-Message-ID-Hash: 4W57T4KCJ3LTHGXGVZGO3LFJB2X4VFU7
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/4W57T4KCJ3LTHGXGVZGO3LFJB2X4VFU7/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Sumit Garg via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Sumit Garg <sumit.garg@kernel.org>
X-Spam: Yes
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> tee_protmem_static_pool_alloc() takes a phys_addr_t base address and
> registers the pool via gen_pool_add(), then protmem_pool_op_static_alloc()
> and protmem_pool_op_static_free() pass physical addresses directly through
> gen_pool_alloc() and gen_pool_free().
> 
> However, gen_pool tracks addresses as unsigned long (32-bit on 32-bit
> kernels) and uses 0 to signal allocation failure. On 32-bit architectures
> with a 64-bit phys_addr_t (such as ARM with LPAE), a pool located at or
> above 4 GiB has its upper 32 bits silently truncated:
> - if the low 32 bits are zero (e.g. 0x100000000), gen_pool_alloc() returns
>   0 and allocation fails with -ENOMEM;
> - otherwise, phys_to_page(pa) maps an unrelated low-memory page and
>   *offs = pa - stp->pa_base underflows.
> 
> This was verified on QEMU ARM32 (virt, cortex-a15, ARM_LPAE, 6G) with
> "mem=1G@0x40000000 mem=512M@0x140000000": allocating from a pool at
> 0x140000000 returned 0x40000000 instead.
> 
> Register the pool with gen_pool_add_virt() using PAGE_SIZE as a non-zero
> synthetic virtual base (matching tee_shm_pool.c), recover the full 64-bit
> physical address with gen_pool_virt_to_phys(), and convert back to the
> synthetic address on free. Also reject zero-sized or overflowing ranges.
> 
> Fixes: c924c65f52c3 ("tee: implement protected DMA-heap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
>
> diff --git a/drivers/tee/tee_heap.c b/drivers/tee/tee_heap.c
> index 007c00156520..db8fb2b69cac 100644
> --- a/drivers/tee/tee_heap.c
> +++ b/drivers/tee/tee_heap.c
> @@ -399,19 +399,21 @@ static int protmem_pool_op_static_alloc(struct tee_protmem_pool *pool,
>  					size_t *offs)
>  {
>  	struct tee_protmem_static_pool *stp = to_protmem_static_pool(pool);
> +	unsigned long va;

The only caller of tee_protmem_static_pool_alloc() is static_protmem_pool_init()
which passes res.result.start, an unsigned long coming from a 32-bit SMC register. So
how can the static pool be at or above 4 GiB on a 32-bit kernel? I suppose your QEMU
test used a modified caller.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
