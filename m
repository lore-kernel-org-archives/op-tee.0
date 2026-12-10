Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E823606A31A
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=lRGZPn1p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m3a5tImq
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 010B250360
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796925384;
	bh=svIoUb/r/F/9sb7XJkPun89EaONdU8BAiAZG3PjSWG8=;
	h=Date:In-Reply-To:References:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=lRGZPn1phEk02sy9z+tgpwUbhR4acgUT+tZ7pzb58So+0R+wFRE/W9QnqmCUo4l8I
	 jOPN/uuBOeRha8/9sleqb28iJaV1bYfryL5GGb0ARLosgYCH4DELyFsUjg11m18QRU
	 sRXAdvCo/AjPN1SRrOdLDAPolR5pQuAS2nJXHiXB9W0Ton8a1fiusGywQ1IQ9dtYQh
	 xS0fmMC077Bhnu0WZEl9PIVIU2wIJ0LA7t1PnklQk9wJN+t0CCMDvasT0EdKRRv8mQ
	 zFGH81ayOygaEv0nsQoGj2g9lxQ8zJPQpFiGPBKsku48/bJg4Llu2CPZmmQ7mb9w/i
	 V2zHF2V3HiByg==
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 1FB3944E0B
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 17:52:32 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m3a5tImq;
	dkim-atps=neutral
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso556705e9.1
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 09:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925151; x=1797529951; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=m3a5tImqxv7U92gz+o6hz6Cubh3QCrI4ENBKUb1B7o1rF20d8DarfY2pQx0NZdguAV
         21wHKyjg8XJY8rXnuCOW9YbqdAyMgz0KeI4dYejMWc/hHEQGNCQcbIHWpFyT2dHkcyUY
         G31jgXgf7W8plGoYy1ndkdXVYlcGNp7tAWE00BJpyCh7zoXYIdiLG8vx85fbdGkdTIUt
         R+IlKScno0jZrsHPyHd7DIQ9+zZuqpn2ccu3SqTd3KPI+v1Gu0EDtnFaXjLrzRUa6T0d
         DqboyBi1dgLO5kRWdsRwbisYDVNoxLw616hbNv1jMnov4aji1NYOh7YW8+AgnY+j/Bj/
         xXvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925151; x=1797529951;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=lBOxKZXTEIKrBvuR8mwhsvQbUzbu25ziV4qLb7oG9khAYtO0ks0rbIDP5uEIMy15pw
         ETfcvmsBDd9PBuiSbOmUoeo5rLBMhByOTtPgmOYmV2aTC39uNEHf0gH+zoW7tjIODALb
         8xF2Yq5/XSI50Ie6aEwIgfCOf4s6KNpYZFX5SfxMk1179z/5yhbckdkZg5HvHA/OVlRQ
         B61VXzVwukjWvmtDSXe5ew5awn1T9yLKjLYmozvARluDrmhcy3lklOpWLk7v4/1+ZBZ7
         fcIdEttUqkThESy/ld4ujCPYARQN86jzDyoCa5IZRQYWnpu2TcVjxAz1nmXfdWmj/Xte
         wG6Q==
X-Forwarded-Encrypted: i=1; AL+hErGx4MbZ4Amw5acRvTrzvohbb3JFEybbiLqE2cxWVfjm7jjDzQgrpWRkj58THuhSZEbVBvn26H8=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z++7JJhcvBQu6c+o7VJAa2w9IpVNP0LuoWRdmCpq1gsH7OmmG1+
	xAFPlHuysT6PzCJNe5/FT3awl7Sg+CD0vIe5MESwvz70DFi0104QXm7275UrTk9Fn+CZdXoig7/
	1HA3Cj/WNb0mHuQF/lVgdGQ==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr1514815e9.31.1796925150787;
 Thu, 10 Dec 2026 09:52:30 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:08 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-9-vdonnefort@google.com>
Subject: [PATCH v4 8/9] arm64: Introduce zap_direct_map() and restore_direct_map()
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-0.70 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	MV_CASE(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[google.com,reject];
	FORGED_SENDER(0.30)[vdonnefort@google.com,33uyaawokbncqyjiizajmobjjbgz.xjhjk-ozzgdnon.ompnozyadmhrvmz.jmb@flex--vdonnefort.bounces.google.com];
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
	FROM_NEQ_ENVFROM(0.00)[vdonnefort@google.com,33uyaawokbncqyjiizajmobjjbgz.xjhjk-ozzgdnon.ompnozyadmhrvmz.jmb@flex--vdonnefort.bounces.google.com];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.128.70:from];
	TAGGED_RCPT(0.00)[dt];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.70:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 1FB3944E0B
X-Spamd-Bar: /
Message-ID-Hash: 6UU6DCMK2LZ2PUGZNOGCMSKMNI5WXO2R
X-Message-ID-Hash: 6UU6DCMK2LZ2PUGZNOGCMSKMNI5WXO2R
X-MailFrom: 33uYaawoKBncqYjiiZajmobjjbgZ.Xjhjk-oZZgdnon.ompnoZYadmhrVmZ.jmb@flex--vdonnefort.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/6UU6DCMK2LZ2PUGZNOGCMSKMNI5WXO2R/>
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

When memory is lent to secure world (e.g. via Arm FF-A), fatal CPU
speculative reads can still occur while it retains a cacheable direct
mapping. Add zap_direct_map() and restore_direct_map() to allow modules
to unmap and remap lent memory. To zap the direct map, either the entire
direct map is at PTE-level (e.g. rodata=on) or the range lies in a
MEMBLOCK_PTEMAP region (e.g. "lendable-dma-pool").

zap_direct_map() guarantees no CPU access from non-secure is possible by
invalidating the lent memory and the TLB. It also protects against
hibernation until all pages are accessible again.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/Kconfig               |   5 +
 arch/arm64/Kconfig         |   1 +
 arch/arm64/mm/pageattr.c   | 232 +++++++++++++++++++++++++++++++++++++
 include/linux/set_memory.h |  18 +++
 4 files changed, 256 insertions(+)

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..b466ae33e569 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -359,6 +359,11 @@ config ARCH_HAS_SET_MEMORY
 config ARCH_HAS_SET_DIRECT_MAP
 	bool
 
+# Select if arch provides zap_direct_map() and restore_direct_map()
+config ARCH_HAS_ZAP_DIRECT_MAP
+	bool
+	depends on ARCH_HAS_SET_DIRECT_MAP
+
 #
 # Select if the architecture provides the arch_dma_set_uncached symbol to
 # either provide an uncached segment alias for a DMA allocation, or
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..b551c8d5effa 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -47,6 +47,7 @@ config ARM64
 	select ARCH_HAS_HW_PTE_YOUNG
 	select ARCH_HAS_SETUP_DMA_OPS
 	select ARCH_HAS_SET_DIRECT_MAP
+	select ARCH_HAS_ZAP_DIRECT_MAP
 	select ARCH_HAS_SET_MEMORY
 	select ARCH_HAS_FORCE_DMA_UNENCRYPTED
 	select ARCH_STACKWALK
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 07d3dd932459..697e77cbb2bf 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -2,11 +2,17 @@
 /*
  * Copyright (c) 2014, The Linux Foundation. All rights reserved.
  */
+#include <linux/atomic.h>
+#include <linux/bsearch.h>
 #include <linux/kernel.h>
+#include <linux/memblock.h>
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/mem_encrypt.h>
 #include <linux/sched.h>
+#include <linux/set_memory.h>
+#include <linux/slab.h>
+#include <linux/suspend.h>
 #include <linux/vmalloc.h>
 #include <linux/pagewalk.h>
 
@@ -374,6 +380,232 @@ int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
 	return __set_direct_map_default_noflush(page, numpages);
 }
 
+#define DIRECT_MAP_ZAP_DISABLED	-1
+
+struct ptemap_range {
+	phys_addr_t start;
+	phys_addr_t end;
+};
+
+static struct ptemap_range *ptemap_ranges __ro_after_init;
+static unsigned int nr_ptemap_ranges __ro_after_init;
+static atomic_t direct_map_zapped;
+
+static int ptemap_range_cmp(const void *key, const void *elem)
+{
+	const struct ptemap_range *req = key;
+	const struct ptemap_range *r = elem;
+
+	if (req->start < r->start)
+		return -1;
+	if (req->start >= r->end)
+		return 1;
+	return 0;
+}
+
+static bool is_ptemap_range(struct page *page, unsigned int nr)
+{
+	phys_addr_t start = page_to_phys(page);
+	phys_addr_t end = start + ((phys_addr_t)nr << PAGE_SHIFT);
+	struct ptemap_range key = { .start = start, .end = end };
+	const struct ptemap_range *r;
+
+	r = bsearch(&key, ptemap_ranges, nr_ptemap_ranges,
+		    sizeof(*ptemap_ranges), ptemap_range_cmp);
+	return r && end <= r->end;
+}
+
+/**
+ * zap_direct_map() - Remove a page range from the kernel direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Cleans and invalidates caches and removes the memory range from the kernel
+ * direct map to prevent speculative CPU accesses. Must be paired with
+ * restore_direct_map().
+ *
+ * Context: Process context. May sleep.
+ * Return:
+ * * 0		- Success.
+ * * -EINVAL	- Invalid @page or @nr is 0.
+ * * -ENODEV	- Direct map cannot be modified and no MEMBLOCK_PTEMAP regions.
+ * * -EFAULT	- MEMBLOCK_PTEMAP regions exist, but [@page, @page + @nr) is
+ *		  outside them.
+ * * -EBUSY	- Direct map zapping is temporarily disabled (hibernation).
+ */
+int zap_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+	bool in_ptemap;
+	int ret;
+
+	might_sleep();
+
+	if (!page || !nr)
+		return -EINVAL;
+
+	in_ptemap = is_ptemap_range(page, nr);
+	if (!in_ptemap && !can_set_direct_map())
+		return nr_ptemap_ranges ? -EFAULT : -ENODEV;
+
+	/* Provides full ordering */
+	if (!atomic_add_unless(&direct_map_zapped, 1, DIRECT_MAP_ZAP_DISABLED))
+		return -EBUSY;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/* Flush any lazy vmap TLB aliases left from a previous use */
+	vm_unmap_aliases();
+
+	dcache_clean_inval_poc(start, end);
+
+	if (in_ptemap)
+		ret = __set_direct_map_invalid_noflush(page, nr);
+	else
+		ret = set_direct_map_invalid_noflush(page, nr);
+
+	if (ret) {
+		atomic_dec(&direct_map_zapped);
+		return ret;
+	}
+
+	flush_tlb_kernel_range(start, end);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(zap_direct_map);
+
+/**
+ * restore_direct_map() - Restore a zapped page range in the direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Restores the default kernel direct mapping and invalidates caches for a range
+ * previously zapped with zap_direct_map().
+ *
+ * Context: Any context.
+ */
+void restore_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+
+	if (WARN_ON_ONCE(!page || !nr))
+		return;
+
+	if (WARN_ON_ONCE(!is_ptemap_range(page, nr) && !can_set_direct_map()))
+		return;
+
+	if (WARN_ON_ONCE(__set_direct_map_default_noflush(page, nr)))
+		return;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/*
+	 * In zap_direct_map(), between dcache_clean_inval_poc() and the TLBI,
+	 * CPUs still have valid cacheable mappings and can speculatively
+	 * allocate clean cache lines. Invalidate them before the memory is
+	 * reused.
+	 */
+	dcache_inval_poc(start, end);
+
+	WARN_ON_ONCE(atomic_dec_return_release(&direct_map_zapped) < 0);
+}
+EXPORT_SYMBOL_GPL(restore_direct_map);
+
+static int direct_map_pm_notify(struct notifier_block *nb,
+				unsigned long mode, void *data)
+{
+	/* Prevent hibernation while unmapped pages may be inaccessible */
+	switch (mode) {
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		if (atomic_cmpxchg_acquire(&direct_map_zapped, 0,
+					   DIRECT_MAP_ZAP_DISABLED))
+			return notifier_from_errno(-EBUSY);
+		break;
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		atomic_cmpxchg(&direct_map_zapped, DIRECT_MAP_ZAP_DISABLED, 0);
+		break;
+	}
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block direct_map_pm_nb = {
+	.notifier_call	= direct_map_pm_notify,
+};
+
+static int __init zap_direct_map_init_ranges(void)
+{
+	struct memblock_region *r;
+	unsigned int nr = 0;
+
+	for_each_mem_region(r) {
+		if (memblock_is_ptemap(r))
+			nr++;
+	}
+
+	if (!nr)
+		return 0;
+
+	ptemap_ranges = kzalloc_objs(*ptemap_ranges, nr);
+	if (!ptemap_ranges)
+		return -ENOMEM;
+
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+
+		if (!memblock_is_ptemap(r))
+			continue;
+
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
+		if (start >= end)
+			continue;
+
+		if (!direct_map_is_ptemap(phys_to_page(start),
+					  (end - start) >> PAGE_SHIFT)) {
+			pr_warn("direct_map: ignoring %pa..%pa: not PTE-mapped\n",
+				&start, &end);
+			continue;
+		}
+
+		if (nr_ptemap_ranges &&
+		    ptemap_ranges[nr_ptemap_ranges - 1].end == start) {
+			ptemap_ranges[nr_ptemap_ranges - 1].end = end;
+		} else {
+			ptemap_ranges[nr_ptemap_ranges].start = start;
+			ptemap_ranges[nr_ptemap_ranges].end = end;
+			nr_ptemap_ranges++;
+		}
+	}
+
+	if (!nr_ptemap_ranges) {
+		kfree(ptemap_ranges);
+		ptemap_ranges = NULL;
+	}
+
+	return 0;
+}
+
+static int __init zap_direct_map_init(void)
+{
+	int ret;
+
+	ret = zap_direct_map_init_ranges();
+	if (ret)
+		pr_warn("direct_map: failed to initialize PTEMAP ranges: %d\n",
+			ret);
+
+	register_pm_notifier(&direct_map_pm_nb);
+
+	return 0;
+}
+early_initcall(zap_direct_map_init);
+
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
 {
 	unsigned long set_prot = 0, clear_prot = 0;
diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..202d90115864 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -5,6 +5,10 @@
 #ifndef _LINUX_SET_MEMORY_H_
 #define _LINUX_SET_MEMORY_H_
 
+#include <linux/errno.h>
+
+struct page;
+
 /**
  * DOC: Kernel page table permissions
  *
@@ -164,6 +168,20 @@ static inline bool can_set_direct_map(void)
 #endif
 #endif /* CONFIG_ARCH_HAS_SET_DIRECT_MAP */
 
+#ifdef CONFIG_ARCH_HAS_ZAP_DIRECT_MAP
+int zap_direct_map(struct page *page, unsigned int nr);
+void restore_direct_map(struct page *page, unsigned int nr);
+#else
+static inline int zap_direct_map(struct page *page, unsigned int nr)
+{
+	return -ENODEV;
+}
+
+static inline void restore_direct_map(struct page *page, unsigned int nr)
+{
+}
+#endif /* CONFIG_ARCH_HAS_ZAP_DIRECT_MAP */
+
 #ifdef CONFIG_X86_64
 int set_mce_nospec(unsigned long pfn);
 int clear_mce_nospec(unsigned long pfn);
-- 
2.56.1.987.g2ec0ab4260-goog

