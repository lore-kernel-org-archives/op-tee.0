Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0D0606A31A
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=MPWKgstq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=anqivXuc
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id AD83A50360
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796925323;
	bh=IVWiWv5aVrpehAXaTqBbKKneaLfFJUFu8GPv9Y1xcRc=;
	h=Date:In-Reply-To:References:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=MPWKgstqFdx8bGV7aqnkK0zirZWB4V2NcUMm+eepKLbt28jFMsMFcLbLXXSA7Cv/x
	 sAq0H6ia4iOfFgcjfD9MXQ1p8yKNXkxxHUhS/FRbVBSnR5b5OU5tvvEUy0ru+CwlY3
	 w/m8pGzKhyLfzLnHYegiyfZLNOEZS2CURzM5M1Vv34KxAl4RvvwXQNgGAHzsZLf74J
	 E6Xt+4q0K3U58HB7pmjjUn6l+qwyowrxfY4RirPNkdqWoPuneQHKVBvK6TCRTm7bCk
	 54xhY/wCaxTgsLOGg3Yevffv8uoyw7hQmHrgF4XGyW7bocOVcaFwbaifME3d+3wqyV
	 Mv+yMe0+v0J0g==
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 4604250371
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 17:52:30 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=anqivXuc;
	dkim-atps=neutral
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e011829easo7974f8f.3
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 09:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925149; x=1797529949; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=anqivXuc0xJbWCnRc/bftnqh4gmDDzWd+sYQTJw5WultdieENJPn2Be4wL67gxTV9Y
         E9IHXbbrAMbD0Zznvn2kPNofk39zGJF1OGABLDEslr/opzH8h7IduwmEYW6MAMaqd626
         +kwduAkezgOkKWkorv1bSu3wL5/KMqWZP+gM9IfOXhauj0GLlfUBE3MkRoLBnpQT+Fbr
         9zRUXmpaqYa46oxElvpg4a/A9MNyh9GB/7P4l2ppO/ya6JGJPP245P2NVNIK9PLVPw1T
         +PiqZleUhRZVbnedw10llQK0I+qJvXSZOCWgbPVIhiRDAKlO1FKXlVHye3IwBUUPJpgX
         AaiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925149; x=1797529949;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=2q3xfFSus1vCvK8vZL8ac/UMzjK5kB19d8dsBF3u5I7zEefAKPCtrNzcU8cQFlW9cJ
         TmUiEAwBR0KqCwxCRZUz6Z9sL36JMlX3AL4O5hxsUFy15fQXVkV5r6uw5crnE4b/NJrc
         UpPLflEWO0Q5+hSCobuVJB32vWYHiw+hk9OMnGf2mbnPsnY5ECZCtx9kLfLgc2dpOU9u
         xGpDQifUpHChh5bnH6gr+zGUq36hcAnrQ2N/G2fdL/DQRKC/nGGnQolSFcqMILD4Y9io
         2lgrfsVTHH+bsUFyhbZyin+dz8ediXd+T/BeMTKzxaJFd/rqkQlfeHJT5YcqpmIt9BWZ
         klJA==
X-Forwarded-Encrypted: i=1; AL+hErHmM95xb8NdUsiPvy+7gIqPMWnLi7z027v9f2qy67gpp2X8PMVoEFA7MgGPgl+2eWwxnrsSnRo=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z/jX7lGHQGVEHZQ/qygjdMZrUupQZtUyLk7FqKIlroyd5fLikpG
	3W29v8LAfiV91xj9lXTztxltu5U4Zo/T2N+fryIj2IWjVrOB/bmWLzNu3G6qlc6geNaXej8uIu9
	DylNjFfe86DbJa5J4+pPmzw==
X-Received: from wmbh14.prod.google.com ([2002:a05:600c:a10e:b0:4bc:20fd:176e])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a210:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bc27a54411mr933745e9.35.1796925149066;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:06 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-7-vdonnefort@google.com>
Subject: [PATCH v4 6/9] arm64: Introduce direct_map_is_ptemap()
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
	FORGED_SENDER(0.30)[vdonnefort@google.com,33eyaawokbnypxihhyzilnaiiafy.wigij-nyyfcmnm.nlomnyxzclgquly.ila@flex--vdonnefort.bounces.google.com];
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
	FROM_NEQ_ENVFROM(0.00)[vdonnefort@google.com,33eyaawokbnypxihhyzilnaiiafy.wigij-nyyfcmnm.nlomnyxzclgquly.ila@flex--vdonnefort.bounces.google.com];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.221.71:from];
	TAGGED_RCPT(0.00)[dt];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.221.71:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 4604250371
X-Spamd-Bar: /
Message-ID-Hash: OL47JSFAIVLMDCOYO5S72P4NBYJY5VHT
X-Message-ID-Hash: OL47JSFAIVLMDCOYO5S72P4NBYJY5VHT
X-MailFrom: 33eYaawoKBnYpXihhYZilnaiiafY.Wigij-nYYfcmnm.nlomnYXZclgqUlY.ila@flex--vdonnefort.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/OL47JSFAIVLMDCOYO5S72P4NBYJY5VHT/>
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

Regions marked with MEMBLOCK_PTEMAP are mapped at page granularity so
their direct mapping can be modified without splitting blocks at
runtime. Introduce direct_map_is_ptemap(), which walks the kernel page
tables during init to verify that every page in a range is backed by a
present non-contiguous PTE.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/include/asm/set_memory.h |  4 ++
 arch/arm64/mm/pageattr.c            | 65 +++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/arch/arm64/include/asm/set_memory.h b/arch/arm64/include/asm/set_memory.h
index 0091ba12200e..a8200f9d05c3 100644
--- a/arch/arm64/include/asm/set_memory.h
+++ b/arch/arm64/include/asm/set_memory.h
@@ -3,12 +3,16 @@
 #ifndef _ASM_ARM64_SET_MEMORY_H
 #define _ASM_ARM64_SET_MEMORY_H
 
+#include <linux/init.h>
+
 #include <asm/mem_encrypt.h>
 #include <asm-generic/set_memory.h>
 
 bool can_set_direct_map(void);
 #define can_set_direct_map can_set_direct_map
 
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages);
+
 int set_memory_valid(unsigned long addr, int numpages, int enable);
 
 int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages);
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index de7bf95003ea..7e476caafd5e 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -102,6 +102,71 @@ bool can_set_direct_map(void)
 		arm64_kfence_can_set_direct_map() || is_realm_world();
 }
 
+static int __init direct_map_is_ptemap_pud_entry(pud_t *pud, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pud_leaf(pudp_get(pud)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pmd_entry(pmd_t *pmd, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pmd_leaf(pmdp_get(pmd)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_entry(pte_t *pte, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	pte_t val = __ptep_get(pte);
+
+	if (!pte_present(val) || pte_cont(val))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_hole(unsigned long addr,
+						unsigned long next, int depth,
+						struct mm_walk *walk)
+{
+	return -EINVAL;
+}
+
+static const struct mm_walk_ops direct_map_is_ptemap_ops __initconst = {
+	.pud_entry	= direct_map_is_ptemap_pud_entry,
+	.pmd_entry	= direct_map_is_ptemap_pmd_entry,
+	.pte_entry	= direct_map_is_ptemap_pte_entry,
+	.pte_hole	= direct_map_is_ptemap_pte_hole,
+};
+
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
+{
+	unsigned long addr, end;
+
+	if (!pfn_valid(page_to_pfn(page)) || !numpages)
+		return false;
+
+	addr = (unsigned long)page_address(page);
+	end = addr + PAGE_SIZE * numpages;
+
+	/*
+	 * Called during boot before runtime linear-map splitting, so it is
+	 * safe to walk the page-table lockless.
+	 */
+	return !walk_kernel_page_table_range_lockless(addr, end,
+						      &direct_map_is_ptemap_ops,
+						      NULL, NULL);
+}
+
 static int update_range_prot(unsigned long start, unsigned long size,
 			     pgprot_t set_mask, pgprot_t clear_mask)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

