Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15386606A31A
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=xakCXQLm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FvqLeWVR
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 6D635454A2
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796925295;
	bh=I5HEphbDjwqQ4gRTP0YEh1o+K+AyuUDfv0oK1avn+vk=;
	h=Date:In-Reply-To:References:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=xakCXQLmUe5WxScAQvHw71+27JNYp3mXSfKUwcCCqORu+S4Z7s1PCuBgtHvy4W6cr
	 T+IH5XTzZsbIWyKU2ItGiBurVcfwcMdgUi+2SyKN5YgxoFZ+uc2mqVFAuH5QS/kBcU
	 mwOKgnVXYQPLME3U++HUKOzdK5wlPgOb9pmEklYpWrKNC2IDUvbOLgkXrmp56brRgs
	 SOPzATVRQjfrqL2u5uEDzVffgsntWdf98c577usVMe9wpDfBvqRHQLHOlCt6wX07rv
	 ezIE9+G5NLe+OG3ajVuUy5Ut8258F8NonjJCBvg+4jVpA6Ary6TOgs3ZnFsCfSmKfA
	 KTb+szSuAmQyw==
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 59B7850369
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 17:52:29 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FvqLeWVR;
	dkim-atps=neutral
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso517185e9.3
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 09:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925148; x=1797529948; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=FvqLeWVRM0UGs7SF6Zjja2apprt8TiQaljPWXA3zVXG7Q2ufKolw4ur7Q8xkPLu2nn
         BTWestHcYTysjUc5TSUYdUDVjmrnLvccE7TSRPp8Ju41+CqdZdoen/fSQv9lbgbTOvyL
         DiZU6vMLt2aoyk2/7rqFUczoJhB3eFne9S4In0y8ENRrCUtofTCmHpMoSPrNWHHVg9sp
         YpHn9qeKVpOX+oXKtIZd2VQOk9LZm7Ni02Kl7FFneDwGTdBVGOsER0AFMpEVJy3zz2mu
         BxbfCTSlpeWUlW1a52d9Pi//YnSWCZNQ3PbK5HDHMzljYUkxmJ6RU7BywrEdtNiuBSrD
         MctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925148; x=1797529948;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=NztPG3b1/PqfscyXVjZTVmvLhNF3JHG9MPVttl345+PIDm2KnUAB97nYeMG3xRaz3z
         qcqzHoF8xhJFfj2xe69KXFHxFimwiCRgmRFtdFHksh2diRAdWMmVBnrUdZOrWXXY0lPY
         whwWi/zYLC0hDyfiq0wHinIRH6Dh7Lz7EnPtikAd1UebGVYlOk/ys1j072CF4fUYnY5D
         nfycdCQMvZd6X5RscpIC93ZCZnhqMaFhUxITTI39XW9QuA4QpGHSS2ImLzH4B3Nk17TQ
         R6WJ/9AVGVTg2ptnKAmQsH3EqxyUVr5eBDD6IrQaQSd52iFNEu6YpgU/u6VEc+j7gKvf
         D9QA==
X-Forwarded-Encrypted: i=1; AL+hErFC0Ryv9bkeUglVGuDQXy5Pi1WhQ4viC+BSpLQRGSmQBdt1PGx8aJUVCKL0Dt61AU/bvM0ckSE=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z/jPZ1De/4mQJV8ztIdkXy6H5qPYenEkEzDEOxwl8DI/i8C0GUc
	FU6wvYTanKdk7bs4/ZqJnOFQNlk94Y711/7HtzIw7w0YwVuR3vPScQQEyL8SIBZynhzxJtiEisx
	NKy8QUaf57MsYAHle/GabvQ==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:15:b0:4bc:245f:67ac with SMTP id 5b1f17b1804b1-4bc27a3df80mr1452485e9.30.1796925148095;
 Thu, 10 Dec 2026 09:52:28 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:05 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-6-vdonnefort@google.com>
Subject: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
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
	FORGED_SENDER(0.30)[vdonnefort@google.com,33oyaawokbnuowhggxyhkmzhhzex.vhfhi-mxxeblml.mknlmxwybkfptkx.hkz@flex--vdonnefort.bounces.google.com];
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
	FROM_NEQ_ENVFROM(0.00)[vdonnefort@google.com,33oyaawokbnuowhggxyhkmzhhzex.vhfhi-mxxeblml.mknlmxwybkfptkx.hkz@flex--vdonnefort.bounces.google.com];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.128.71:from];
	TAGGED_RCPT(0.00)[dt];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.71:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 59B7850369
X-Spamd-Bar: /
Message-ID-Hash: 46YEWPVD326LNDTTTQR474HPMGT5S2YE
X-Message-ID-Hash: 46YEWPVD326LNDTTTQR474HPMGT5S2YE
X-MailFrom: 33OYaawoKBnUoWhggXYhkmZhhZeX.Vhfhi-mXXeblml.mknlmXWYbkfpTkX.hkZ@flex--vdonnefort.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/46YEWPVD326LNDTTTQR474HPMGT5S2YE/>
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

On arm64, when memory is lent to secure world (e.g. via Arm FF-A), fatal
CPU speculative reads can still occur while it retains a cacheable
direct mapping. Introduce the "lendable-dma-pool" reserved-memory CMA
pool to force PTE-level mappings with MEMBLOCK_PTEMAP in a specific
region instead of having to split the entire direct map to PTE-level.

Devices may use the pool via "memory-region" or "linux,cma-default":

  reserved-memory {
      #address-cells = <0x2>;
      #size-cells = <0x2>;
      ranges;

      linux,cma {
          compatible = "lendable-dma-pool";
          reusable;
          linux,cma-default;
          size = <0x0 0x4000000>;
      };
  };

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/Kconfig    |  4 +++
 kernel/dma/Makefile   |  1 +
 kernel/dma/lendable.c | 78 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 83 insertions(+)
 create mode 100644 kernel/dma/lendable.c

diff --git a/kernel/dma/Kconfig b/kernel/dma/Kconfig
index 3830a63ae032..4139d9755571 100644
--- a/kernel/dma/Kconfig
+++ b/kernel/dma/Kconfig
@@ -192,6 +192,10 @@ config DMA_CMA
 
 if  DMA_CMA
 
+config DMA_LENDABLE
+	def_bool y
+	depends on OF_RESERVED_MEM
+
 config DMA_NUMA_CMA
 	bool "Enable separate DMA Contiguous Memory Area for NUMA Node"
 	depends on NUMA
diff --git a/kernel/dma/Makefile b/kernel/dma/Makefile
index 6977033444a3..6b257d82bd9b 100644
--- a/kernel/dma/Makefile
+++ b/kernel/dma/Makefile
@@ -4,6 +4,7 @@ obj-$(CONFIG_HAS_DMA)			+= mapping.o direct.o
 obj-$(CONFIG_DMA_OPS_HELPERS)		+= ops_helpers.o
 obj-$(CONFIG_ARCH_HAS_DMA_OPS)		+= dummy.o
 obj-$(CONFIG_DMA_CMA)			+= contiguous.o
+obj-$(CONFIG_DMA_LENDABLE)		+= lendable.o
 obj-$(CONFIG_DMA_DECLARE_COHERENT)	+= coherent.o
 obj-$(CONFIG_DMA_API_DEBUG)		+= debug.o
 obj-$(CONFIG_SWIOTLB)			+= swiotlb.o
diff --git a/kernel/dma/lendable.c b/kernel/dma/lendable.c
new file mode 100644
index 000000000000..2e93a0b673c1
--- /dev/null
+++ b/kernel/dma/lendable.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Lendable DMA Contiguous Memory Pool
+ *
+ * Reserved-memory CMA pool compatible with "lendable-dma-pool" backed by
+ * MEMBLOCK_PTEMAP so its pages can be unmapped from the kernel direct map.
+ *
+ * Copyright (C) 2026 Google LLC
+ * Author: Vincent Donnefort <vdonnefort@google.com>
+ */
+
+#include <linux/cma.h>
+#include <linux/init.h>
+#include <linux/memblock.h>
+#include <linux/mm.h>
+#include <linux/of_reserved_mem.h>
+
+#include "contiguous.h"
+
+/*
+ * rmem_cma_ops returns -ENODEV on invalid DT properties so "shared-dma-pool"
+ * can fall back to rmem_dma_ops. "lendable-dma-pool" has no fallback, and
+ * of_reserved_mem treats -ENODEV as non-fatal (leaving the region reserved),
+ * so translate it to -EINVAL.
+ */
+static int __init rmem_lendable_err(int ret)
+{
+	return ret == -ENODEV ? -EINVAL : ret;
+}
+
+static int __init rmem_lendable_validate(unsigned long node, phys_addr_t *align)
+{
+	return rmem_lendable_err(rmem_cma_ops.node_validate(node, align));
+}
+
+static int __init rmem_lendable_fixup(unsigned long node, phys_addr_t base, phys_addr_t size)
+{
+	int ret;
+
+	if (!IS_ALIGNED(base | size, CMA_MIN_ALIGNMENT_BYTES))
+		return -EINVAL;
+
+	ret = rmem_lendable_err(rmem_cma_ops.node_fixup(node, base, size));
+	if (ret)
+		return ret;
+
+	return memblock_mark_ptemap(base, size);
+}
+
+static int __init rmem_lendable_setup(unsigned long node, struct reserved_mem *rmem)
+{
+	int ret = rmem_lendable_err(rmem_cma_ops.node_init(node, rmem));
+
+	if (ret)
+		memblock_clear_ptemap(rmem->base, rmem->size);
+
+	return ret;
+}
+
+static int rmem_lendable_device_init(struct reserved_mem *rmem, struct device *dev)
+{
+	return rmem_cma_ops.device_init(rmem, dev);
+}
+
+static void rmem_lendable_device_release(struct reserved_mem *rmem, struct device *dev)
+{
+	rmem_cma_ops.device_release(rmem, dev);
+}
+
+static const struct reserved_mem_ops rmem_lendable_ops = {
+	.node_validate	= rmem_lendable_validate,
+	.node_fixup	= rmem_lendable_fixup,
+	.node_init	= rmem_lendable_setup,
+	.device_init	= rmem_lendable_device_init,
+	.device_release	= rmem_lendable_device_release,
+};
+
+RESERVEDMEM_OF_DECLARE(cma_lendable, "lendable-dma-pool", &rmem_lendable_ops);
-- 
2.56.1.987.g2ec0ab4260-goog

