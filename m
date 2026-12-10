Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12770606A690
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=HFDknjYz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YXa+GH17
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 5EE0350372
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796925150;
	bh=/RhZ9Zb0+MclNYFliWipLG7cyqCnvoa5wGIAxcgSvt4=;
	h=Date:Subject:To:CC:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From:Reply-To:From;
	b=HFDknjYzUAjIx1EJF/7UEw20QKlA7P0aRAsjjMAN8UkvRATtJQzLjBRPi8VrWdnoN
	 XWocdF7f+HBlBZ6nxLzKAwZsLKzen1eRL1KW0AJrCrhAKS32ZCHMO3mxpuCN4Cpnm7
	 qBOUMPd+Upb/z0M4fUnHj9EDRr3OWE0/FVtQ1Wre5vLAv834TJSGXpkrDzjknyS1L7
	 RdbF6vIo8eUMdDXmAuobutg9Q2mTZzfmSokPHLYdW4KG69cs0vIHiTaoUIsb1C2XXI
	 e6hIQI6yRg844Y9RV/jrWTPqn4aISkYMvxLriclRPZ13Q1Xl6dPsNpIxZFtOf0ileh
	 QofrCXsnMtWOw==
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id D35B144E0B
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 17:52:24 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YXa+GH17;
	dkim-atps=neutral
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so10954f8f.3
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 09:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925144; x=1797529944; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=YXa+GH17EK29kvDgrugw1f2MO4rdYri4ypCDWw9kywaBzNtPrUauT4N9DAJZaAmrkQ
         iJBDrJGxFrUca2B6i21JywV5A0ZCsPG6prC0aZulKxXgu3Fn2XQWzKqvjnL39ZR59P0M
         3AGFG+Rjn4FRtjLV2RyfP2NCJ1ZCtWXySVboq9JO8AZsUD+qQkxBfH/xpeX8BbZ2rMBt
         Uc9uCGMSgf35bAEcBJTWfsqwL014ouvy0D2gEfraKUFduv8v+c6apXYIofn/n+P3bI9b
         Twrme3PwdEJuocm7ypumB74T0rAsSfCMVHFxhqX4UFpjumPFFthsqvJlbn9WZxJs1d/Y
         O+bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925144; x=1797529944;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=iTKjGL03JL6jQmz4D6BE6m3MaoSg6sDY7SXtvA/N4RYy7dKjrwhhN0jwiNDz6GXSSk
         aZVKIAa2wAiuGKPPg8d3FzFPh3AIhsgxZb6K2+Qyq0HCHSPQ/ABaRJN7YhXLKpSRdBar
         LUJz/AD1r582JQIu2HuQ8YWYp+but0GURz3jSGZ3lfJinwY4sgfDgaNqRzDMsmtfFRa/
         SgkK/ClQ7GwJ1R8cwTQeq3+ay4gdbeWIPXXhaotNJNwEuzHXxApp0nxwEve0jeyQoBBb
         XFC2asYSelAfn6nrB/EMnl7SEVlaz+2zTaqT0sCXVGLrGoy7SueBySZ+9lmU6ZW4zJ+0
         xPKw==
X-Forwarded-Encrypted: i=1; AL+hErGUYBfQJp/eFkj9ZdmgqcsV1A9KbfZjSCg9L/42cXnE3SI3CIPoGk4xl4b8R8KZM8EYUuiCVUk=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z/mRmpxtUNdALnL8CeG98g07YfUPutK28Q5KCCJDTlxzt52DpQp
	dieN30QQZRNpV7fYQvgJ7grrtIFipt6SFwSv3DY44LDLXjg83VA/pbd/LHITnS5PXFuGmpKFP1T
	MsVCImGXcpoh8EgwKnm5dhw==
X-Received: from wmbjw11.prod.google.com ([2002:a05:600c:574b:b0:4bc:1299:841a])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:34c8:b0:4bc:31e:98ef with SMTP id 5b1f17b1804b1-4bc27a0d9cbmr2086705e9.9.1796925143480;
 Thu, 10 Dec 2026 09:52:23 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:00 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-1-vdonnefort@google.com>
Subject: [PATCH v4 0/9] arm64: Unmap FF-A lent memory from direct map
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-0.70 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	DMARC_POLICY_ALLOW(-0.50)[google.com,reject];
	MV_CASE(0.50)[];
	FORGED_SENDER(0.30)[vdonnefort@google.com,31-yaawokbnajrcbbstcfhuccuzs.qcacd-hsszwghg.hfighsrtwfakofs.cfu@flex--vdonnefort.bounces.google.com];
	R_DKIM_ALLOW(-0.20)[google.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17];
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
	FROM_NEQ_ENVFROM(0.00)[vdonnefort@google.com,31-yaawokbnajrcbbstcfhuccuzs.qcacd-hsszwghg.hfighsrtwfakofs.cfu@flex--vdonnefort.bounces.google.com];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.221.69:from];
	TAGGED_RCPT(0.00)[dt];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.221.69:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: D35B144E0B
X-Spamd-Bar: /
Message-ID-Hash: QX5TVNHFJ6T5FXDEWAQO3E2LJB4RHF3D
X-Message-ID-Hash: QX5TVNHFJ6T5FXDEWAQO3E2LJB4RHF3D
X-MailFrom: 31-YaawoKBnAjRcbbSTcfhUccUZS.Qcacd-hSSZWghg.hfighSRTWfakOfS.cfU@flex--vdonnefort.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/QX5TVNHFJ6T5FXDEWAQO3E2LJB4RHF3D/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Vincent Donnefort via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Vincent Donnefort <vdonnefort@google.com>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series is a follow-up to the discussion that has started here [1].

When memory is lent to the Secure world via FF-A, CPU speculative
accesses from NS to the lent pages can still occur as long as it retains
a cacheable mapping to it.

Ideally, lent memory would be "no-map" but that would mean giving up
MiBs of useful memory, so let's try to do better with the help of a CMA
pool.

On arm64, modifying the direct map at runtime is generally restricted
because the linear map defaults to block mapping and splitting blocks at
runtime may trigger fatal page fault, unless the CPU implements BBML3
or the entire direct map was mapped at page granularity from boot.
Forcing last-level mappings system-wide incurs a severe penalty we want
to avoid. Instead, this series introduces targeted last-level mappings
for designated memory regions, along with zap_direct_map() and
restore_direct_map() to unmap and remap pages on lend/reclaim
transitions:

1. memblock:
   - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.

2. dma-mapping:
   - Introduce the "lendable-dma-pool" CMA reserved-memory driver, which marks
     its region with MEMBLOCK_PTEMAP.

3. arm64 direct map support:
   - Introduce zap_direct_map() and restore_direct_map() to unmap and restore
     pages from the direct map (with hibernation protection), supporting both
     MEMBLOCK_PTEMAP regions and globally modifiable direct maps
     (can_set_direct_map()).

4. OP-TEE support:
   - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
     zap_direct_map() and restore_direct_map().

Testing:
========

Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
under both SMC and FF-A transports [2]

static void dump_direct_map(const char *label)
{
	printf("\n=== %s ===\n", label);
	fflush(stdout);
	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
	fflush(stdout);
}

int main(int argc, char *argv[])
{
	int heap_fd;
	int dmabuf_fd;
	struct dma_heap_allocation_data data = { 0 };
	size_t size = 1024 * 1024; /* 1MB */

	if (argc > 1)
		size = strtoul(argv[1], NULL, 0);

	dump_direct_map("BEFORE ALLOCATION");

	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
	if (heap_fd < 0) {
		perror("open /dev/dma_heap/protected,secure-video");
		return 1;
	}

	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);

	data.len = size;
	data.fd_flags = O_RDWR | O_CLOEXEC;
	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
		close(heap_fd);
		return 1;
	}

	dmabuf_fd = data.fd;
	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);

	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");

	printf("\nReleasing dmabuf_fd...\n");
	close(dmabuf_fd);
	close(heap_fd);

	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");

	return 0;
}

[1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
[2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8

Changelog:

v4:
  - Replace dma_{zap,restore}_direct_map() with generic {zap,restore}_direct_map()
    in <linux/set_memory.h> and move range tracking and hibernation protection to
    arch/arm64/mm/pageattr.c so non-CMA callers can share the interface.
  - Use PAGE_ALIGN_DOWN() and clarify the commit message in
    "arm64: Add support for MEMBLOCK_PTEMAP" (Mike).
  - Do not restore OP-TEE dynamic protected memory if reclaim_protmem()
    fails (Sashiko).
  - Drop Sumit's v3 tags on "dma-mapping: Introduce lendable-dma-pool" and the
    OP-TEE patch due to the API and error-handling rework.
  - Rebase onto v7.4-rc4.

v3 (https://lore.kernel.org/all/20261111110738.872947-1-vdonnefort@google.com/):
  - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
    "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
  - move conflict check to flag-setting time in memblock_setclr_flag()
    (Mike)
  - Rebase onto v7.4-rc1.

v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
  - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
  - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
  - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
  - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
  - dt-bindings: Document arm,ffa-lend-pool (Rob)
  - Rework the Optee support with a separate ffa_lend_pool.c file.
  - use walk_kernel_page_table_range_lockless() for
    can_set_direct_map_range() to fix folded page table (Sashiko)
  - Add missing TLB flush in ffa_prepare_lend()
  - Disable hibernation
  - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)

v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)

Vincent Donnefort (9):
  memblock: Introduce MEMBLOCK_PTEMAP
  arm64: Add support for MEMBLOCK_PTEMAP
  dma-contiguous: Expose rmem_cma_ops
  dt-bindings: reserved-memory: Add lendable-dma-pool
  dma-mapping: Introduce lendable-dma-pool
  arm64: Introduce direct_map_is_ptemap()
  arm64: Extract non-splitting direct map helpers
  arm64: Introduce zap_direct_map() and restore_direct_map()
  optee: Unmap dynamic protected memory from direct map

 .../reserved-memory/lendable-dma-pool.yaml    |  58 +++
 arch/Kconfig                                  |   5 +
 arch/arm64/Kconfig                            |   1 +
 arch/arm64/include/asm/set_memory.h           |   4 +
 arch/arm64/mm/mmu.c                           |  22 +-
 arch/arm64/mm/pageattr.c                      | 355 +++++++++++++++++-
 drivers/tee/optee/protmem.c                   |  55 ++-
 include/linux/memblock.h                      |   9 +
 include/linux/set_memory.h                    |  18 +
 kernel/dma/Kconfig                            |   4 +
 kernel/dma/Makefile                           |   1 +
 kernel/dma/contiguous.c                       |   4 +-
 kernel/dma/contiguous.h                       |  10 +
 kernel/dma/lendable.c                         |  78 ++++
 mm/memblock.c                                 |  39 +-
 15 files changed, 630 insertions(+), 33 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
 create mode 100644 kernel/dma/contiguous.h
 create mode 100644 kernel/dma/lendable.c


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.987.g2ec0ab4260-goog

