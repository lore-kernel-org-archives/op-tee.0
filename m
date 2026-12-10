Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA73606A31A
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=Iy8buHgX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KDSOhb1K
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 5275D44A43
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796925238;
	bh=Uj5eijf2wMRXQYM186LAoICZb5LsDQSlnCx805FS71Q=;
	h=Date:In-Reply-To:References:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=Iy8buHgX6W3BjvGzppvOBkVAOCOkiIw9BpOjW6DfAoBsjTWnc+6Ao6NOi5Wb2Ih5g
	 JmD1B+sq37/Hu4yngOAkXSntbtiQ1pSmYPhxUzO9rl+N3h4V4D94ncrmtUp664+nZi
	 HcxDspATFOOn5wcP6BGbm//nCaPQcnX9KcAY2NTmwHO3sH6mx0+fdNwa2FpjCV5JxS
	 Updq+K9FQe0V1JaniOLdfK9rvg3xYglTptW1DByeCBRUspUDt1YBGn+XZF4pbRDnyj
	 6GvDrTEjn86WMyPih23eMO6h3S+S/bMN3nUiN1YImpQ5iyIXw8tqM+SIJDTlYtGD/t
	 d3ybl5NZCRHow==
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 0C018454E0
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 17:52:28 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KDSOhb1K;
	dkim-atps=neutral
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc07bcb7ebso560115e9.0
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 09:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925147; x=1797529947; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=KDSOhb1KbBd6GZe+fyUp/VMVGBJN9J7h5DcN0MRSuDFonB3X6hzjouuml+RrWxJ7Jg
         JuzNctTU7Dh7n0Eh4XQthiJnVvNrYXUqb4fqenlOcdJWInUj/kPEOfJZZDwQ138dJTGl
         Oau5RRCq5Y6AMWO65yJkylxzPip4A2aAta1UAcu7fDQgCL7zEVofgOH1hoBOAf2fAQsU
         Ztk24HarAQiUcEQS1qItdzqS2egbtVGkPztKNR1D9jnvAEFfCt0o1GRGS9qV8K5lnMLK
         yCBwLFXdkZu2q0FqaK6jVXxVJoePJGkjXCAdmctDEED9TgAXg0v7YZj4lzlRNQt5flp/
         /11w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925147; x=1797529947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=Qnmi/jRDg8BBQJbMykbtjMzM14/N5zRTpvbcJ83ABA4zkq9o3XwUFta15ilsawk4Wm
         0p3lf6PQjD2RFMzYDZZyOi47sNgIC5QfJWttWn+umwWZ2jCHCK2d9mwUdhEFr5ToVDza
         8oFBW52O02caV+I+OOJ2wQTdH4JI4LYuOCYPliGW1OblazdE9g0YGjwVzgfQExgYGRj9
         oSG7o2FpmKeUqwEBP7Ml0k03o9hz6NQ1SB/Wc7ydU4OMTCs/6T/gZUi7mRMKXdFES8hE
         fV0qqTx5UWtvY9ziMspaEfheAwTwAysDvejljOAz4aDYRyUCVZJEjRdRvmXCGW4bSRsy
         UrGw==
X-Forwarded-Encrypted: i=1; AL+hErE6X7PJWycS3+5/AOuNjRGltzxj2Rgvoi61MhscYSai2m6SZ1pPtOWXL38syh5Gb2Zhm2sYe18=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z8PgmddEWDjQ1CRmLfT0ZnsUAHUNxLzcQv0+J4cTteHTioYeJuf
	IiPeRiTNfdwmYX3nYFpgesy7/Z1Ju5ezNZ+HAz+qD7M3jFFpW3hx3rQJ79VFX6byLDt/OB1URNW
	zfF/qA7rKxqtmPbULNBzbsw==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6c8f:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc27a2e318mr1394465e9.14.1796925146457;
 Thu, 10 Dec 2026 09:52:26 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:03 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-4-vdonnefort@google.com>
Subject: [PATCH v4 3/9] dma-contiguous: Expose rmem_cma_ops
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-0.70 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	MV_CASE(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[google.com,reject];
	FORGED_SENDER(0.30)[vdonnefort@google.com,32uyaawokbnmmufeevwfikxffxcv.tfdfg-kvvczjkj.kiljkvuwzidnriv.fix@flex--vdonnefort.bounces.google.com];
	R_DKIM_ALLOW(-0.20)[google.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17:c];
	MIME_GOOD(-0.10)[text/plain];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[25];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[google.com:+];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[vdonnefort@google.com,32uyaawokbnmmufeevwfikxffxcv.tfdfg-kvvczjkj.kiljkvuwzidnriv.fix@flex--vdonnefort.bounces.google.com];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.128.70:from];
	TAGGED_RCPT(0.00)[dt];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.70:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 0C018454E0
X-Spamd-Bar: /
Message-ID-Hash: W7ETBUY5YFQTJBCYPGCLID2ZTRTCFGZK
X-Message-ID-Hash: W7ETBUY5YFQTJBCYPGCLID2ZTRTCFGZK
X-MailFrom: 32uYaawoKBnMmUfeeVWfikXffXcV.Tfdfg-kVVcZjkj.kiljkVUWZidnRiV.fiX@flex--vdonnefort.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/W7ETBUY5YFQTJBCYPGCLID2ZTRTCFGZK/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Vincent Donnefort via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Vincent Donnefort <vdonnefort@google.com>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose rmem_cma_ops via a kernel/dma-private header so the upcoming
lendable-dma-pool reserved-memory handler can wrap the CMA callbacks
instead of duplicating them.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/contiguous.c |  4 +++-
 kernel/dma/contiguous.h | 10 ++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 kernel/dma/contiguous.h

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 90937dc7c627..22d6e54aea35 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -46,6 +46,8 @@
 #include <linux/cma.h>
 #include <linux/nospec.h>
 
+#include "contiguous.h"
+
 #ifdef CONFIG_CMA_SIZE_MBYTES
 #define CMA_SIZE_MBYTES CONFIG_CMA_SIZE_MBYTES
 #else
@@ -578,7 +580,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 	return 0;
 }
 
-static const struct reserved_mem_ops rmem_cma_ops = {
+const struct reserved_mem_ops rmem_cma_ops = {
 	.node_validate  = rmem_cma_validate,
 	.node_fixup	= rmem_cma_fixup,
 	.node_init	= rmem_cma_setup,
diff --git a/kernel/dma/contiguous.h b/kernel/dma/contiguous.h
new file mode 100644
index 000000000000..9b1fdbfc794f
--- /dev/null
+++ b/kernel/dma/contiguous.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _KERNEL_DMA_CONTIGUOUS_H
+#define _KERNEL_DMA_CONTIGUOUS_H
+
+#ifdef CONFIG_OF_RESERVED_MEM
+struct reserved_mem_ops;
+extern const struct reserved_mem_ops rmem_cma_ops;
+#endif
+
+#endif /* _KERNEL_DMA_CONTIGUOUS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

