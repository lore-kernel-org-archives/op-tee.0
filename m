Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA2B606A327
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=0JwBFyKh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gqJfOzZE
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 02ADA50372
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796925209;
	bh=5v77Uwh3TO5e5hapB7gWzr01JWYWv8UiTRGG2O8SaGk=;
	h=Date:In-Reply-To:References:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=0JwBFyKhnORYZg/kBHv6lSAf/wSC26B7u4UzQ0QEiZiqXMAjE9J+x6YbthyL/JcsK
	 9vXu8b+vKO9R95pfaVg3zsr+5KHst0us6hpwI3Cy3BaYxxZnT7axSq3IK8h5Npj/P4
	 UnL9OfFkReal6YiRwD/uCNUp0dnzwPKF5soEzcI6s3PVY21pzO2wWPQq4h45XeyZ+P
	 g7T/vE90N8uk7JiKJJ/UY5EpidKZzjh+NuK+jP/hfqMJsmWpmPG8RUxIS5OH4oRuxf
	 Zl9vxlKOoO8VZhwnNOU8qTScuGi20atWubvoooXUzno5cWQaZjEC/atgGOT+bFjDk4
	 KiO1XNCScAVcw==
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id E401D44E0B
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 17:52:26 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gqJfOzZE;
	dkim-atps=neutral
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso10192f8f.3
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 09:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925146; x=1797529946; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=gqJfOzZEGXY8vLyG+ozEH0LnyJJLyGHoS50JBUfqHUgW0sliCXu8m+Oe4P0+EwdbnV
         ODWZv2OOBiDunrjKsRjsfS4ATpBL+5L9kPf3i2+9yFboDjNQpd+m7CJQ6HmtqlN8NvV4
         km30z6axAszYwYivl0j8VohgEf4O8ZNAFQBP1U0GXbFa8SKwaxjmoAV0/mBSz3m/aLBK
         i+ogX4Xnwo0Ob7nE0IAvEeQ5crt01n4OZ8BGOjMXGOg8Zojk+T9PipCBoZMx94phBbFm
         uvMK1jNoB81/R1uCNjbIH7KWHOTZb66PeJSfTj6/Ms3yivi1A4OBOsremFDJpSH87qlA
         dR6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925146; x=1797529946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=F92Tpn7GfW8wCtfVqiA4hAis0szw/F1g3tBRAEOLS3eTUR57CKEgYQOrKo4HUIG2cX
         Gbv1dlagbeyvD2OsWG71ZFI6zs/HO7yctS3yntsbw5P50UqYlyxKv0j/UPDKoJCkodin
         Z24y5Uid58g9mjG2XiQAN6x5usvVFATh8C1urG8icC67XOn1z6q5dtUzMnL0yxbfwZc8
         sJJOlq7UiypRgU02pBOPasLTK0oes6fNXZZNIFGxp2uru9gB5lodAteN8E7e2H5dD9bK
         RL1v2X7g6Eht6x+NpCXWjEDHpEI8w2sAwAMqHkg3sErZibHKqBXb56v+TM/YT5FCatvz
         ZDoA==
X-Forwarded-Encrypted: i=1; AL+hErGJLWHJTK0S0OnUlIBmNwsoYfsapmdDLqSjKpWMIIl8n81t3wMhOAbojHcj2Hpq+whjxbW3UY8=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uHTkLBJvuO8TCmnyqLhc28oKWQcDfjEoZrB3i36+mUu6oVj7u6j
	waCOMwUjyzIQvUqc1Vn7jmeG30lrW1NJNfEnPUWgKvn7fQ6fsCRXHon2bq5U1auwEFcyzJ6uhWw
	Q/0BtPiBrJJdgfu8hcfUsNg==
X-Received: from wrfa15.prod.google.com ([2002:a05:6000:50f:b0:4db:dde9:b914])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4504:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4e04879959dmr8821689f8f.11.1796925145356;
 Thu, 10 Dec 2026 09:52:25 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:02 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-3-vdonnefort@google.com>
Subject: [PATCH v4 2/9] arm64: Add support for MEMBLOCK_PTEMAP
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
	FORGED_SENDER(0.30)[vdonnefort@google.com,32eyaawokbniltedduvehjweewbu.secef-juubyiji.jhkijutvyhcmqhu.ehw@flex--vdonnefort.bounces.google.com];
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
	FROM_NEQ_ENVFROM(0.00)[vdonnefort@google.com,32eyaawokbniltedduvehjweewbu.secef-juubyiji.jhkijutvyhcmqhu.ehw@flex--vdonnefort.bounces.google.com];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.221.71:from];
	TAGGED_RCPT(0.00)[dt];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.221.71:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: E401D44E0B
X-Spamd-Bar: /
Message-ID-Hash: T7ADZGBM4UGZPVORFHEEIHRBKHSS4W4Y
X-Message-ID-Hash: T7ADZGBM4UGZPVORFHEEIHRBKHSS4W4Y
X-MailFrom: 32eYaawoKBnIlTeddUVehjWeeWbU.Secef-jUUbYiji.jhkijUTVYhcmQhU.ehW@flex--vdonnefort.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/T7ADZGBM4UGZPVORFHEEIHRBKHSS4W4Y/>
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

Force a PTE-level mapping for memblock regions with the MEMBLOCK_PTEMAP
flag set. This also disables contiguous PTEs to make sure any page from
the memblock region can be safely unmapped from the linear map.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/mmu.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 19459a4a870a..f90138dcfcc2 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1184,9 +1184,8 @@ static void __init map_mem(void)
 	phys_addr_t init_begin = __pa_symbol(__init_begin);
 	phys_addr_t init_end = __pa_symbol(__init_end);
 	phys_addr_t kernel_end = __pa_symbol(__bss_stop);
-	phys_addr_t start, end;
 	int flags = NO_EXEC_MAPPINGS;
-	u64 i;
+	struct memblock_region *r;
 
 	/*
 	 * Setting hierarchical PXNTable attributes on table entries covering
@@ -1226,9 +1225,14 @@ static void __init map_mem(void)
 		       flags);
 
 	/* map all the memory banks */
-	for_each_mem_range(i, &start, &end) {
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+		int rflags = flags;
+
+		if (memblock_is_nomap(r))
+			continue;
 		/*
-		 * for_each_mem_range may return sub-page-aligned boundaries
+		 * for_each_mem_region may return sub-page-aligned boundaries
 		 * after memblock_mark_nomap() splits regions at byte precision.
 		 * __create_pgd_mapping_locked aligns phys down to PAGE_MASK,
 		 * which could accidentally map no-map memory on the boundary.
@@ -1237,17 +1241,21 @@ static void __init map_mem(void)
 		 * regions. The cost is at most one page of unmapped gap at
 		 * each boundary.
 		 */
-		start = PAGE_ALIGN(start);
-		end = end & PAGE_MASK;
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
 		if (start >= end)
 			continue;
+
+		if (memblock_is_ptemap(r))
+			rflags |= NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
+
 		/*
 		 * The linear map must allow allocation tags reading/writing
 		 * if MTE is present. Otherwise, it has the same attributes as
 		 * PAGE_KERNEL.
 		 */
 		__map_memblock(start, end, pgprot_tagged(PAGE_KERNEL),
-			       flags);
+			       rflags);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

